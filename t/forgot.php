<?php
/** Email a link to set or reset the tenant password. */
define('NY_APP', 'tenant');
require dirname(__DIR__) . '/core/bootstrap.php';
require NY_ROOT . '/layout/tenant_auth.php';
if (is_post()) {
    verify_csrf(); $email = strtolower((string)input('email'));
    if (!rate_limit('tforgot:' . client_ip(), 5, 900)) flash('error', 'Too many tries. Wait 15 minutes.');
    else {
        $found = filter_var($email, FILTER_VALIDATE_EMAIL) ? array_filter(tenants_by_login($email), fn($t) => $t['portal_status'] !== 'disabled') : [];
        if (!$found) flash('error', 'No tenant account uses that email. Check the spelling, or ask your landlord or caretaker to add it.');
        else {
            foreach ($found as $t) {
                $k = bin2hex(random_bytes(16));
                update('ppt_tenants', ['portal_invite_hash' => hash('sha256', $k), 'portal_invite_expires' => date('Y-m-d H:i:s', time() + 3600)], 'id = :id', ['id' => $t['id']]);
                $link = abs_url('t/join.php', ['k' => $k]);
                send_email((int)$t['account_id'], $t['email'], 'Set your tenant portal password', '<p>Hi ' . e($t['name']) . ',</p><p>Use this link within one hour to choose your password for ' . e($t['landlord']) . ':</p><p><a href="' . e($link) . '">' . e($link) . '</a></p><p>If you didn\'t ask for this, ignore this email.</p>', 'reset', (int)$t['id']);
            }
            flash('success', 'Link sent. Check your inbox and spam folder.');
        }
    }
}
t_auth_page(null, 'Set or reset password', '<form method="post" class="space-y-4">' . csrf_field() . '
  <label class="block"><span class="ny-label">Your email</span><input name="email" type="email" class="ny-input" required autofocus autocomplete="email"></label>
  <button class="ny-btn w-full bg-accent text-accentink !py-3">Email me a link</button>
  <p class="text-sm text-center"><a class="underline text-muted" href="' . e(url('t/login.php')) . '">Back to sign in</a></p></form>', 'Use the email your landlord has for you.');
