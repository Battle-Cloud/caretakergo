<?php
/** Choose a password, from a landlord invite or an emailed reset link. The token identifies the tenant. */
define('NY_APP', 'tenant');
require dirname(__DIR__) . '/core/bootstrap.php';
require NY_ROOT . '/layout/tenant_auth.php';
$k = (string)($_GET['k'] ?? $_POST['k'] ?? '');
$t = $k ? one("SELECT t.* FROM ppt_tenants t JOIN acc_accounts a ON a.id = t.account_id WHERE a.status = 'active' AND t.portal_invite_hash = ? AND t.portal_invite_expires > NOW() AND t.portal_status <> 'disabled'", [hash('sha256', $k)]) : null;
if (!$t) { flash('error', 'That link has expired or was already used. Ask for a new one below.'); redirect(url('t/forgot.php')); }
$acc = account((int)$t['account_id']);
if (is_post()) {
    verify_csrf(); $pw = (string)($_POST['password'] ?? '');
    $email = $t['email'] ?: strtolower(trim((string)input('email')));
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) flash('error', 'Enter a valid email. You will sign in with it.');
    elseif (strlen($pw) < 8) flash('error', 'Use at least 8 characters.');
    elseif ($pw !== ($_POST['password2'] ?? '')) flash('error', 'The two passwords don\'t match.');
    else {
        $first = $t['portal_status'] !== 'active';
        update('ppt_tenants', ['email' => $email, 'portal_password_hash' => password_hash($pw, PASSWORD_DEFAULT), 'portal_status' => 'active', 'portal_invite_hash' => null, 'portal_invite_expires' => null], 'id = :id', ['id' => $t['id']]);
        if ($first) notify_account((int)$acc['id'], $t['name'] . ' joined the tenant portal', 'They can now see their bills and receipts.', 'fa-user-check', page('tenant', ['id' => $t['id']]));
        tenant_start_session($t); redirect(url('t/', $first ? ['welcome' => 1] : []));
    }
}
$mail = $t['email'] ? '<p class="text-sm">You will sign in with <b>' . e($t['email']) . '</b></p>'
    : '<label class="block"><span class="ny-label">Your email</span><input name="email" type="email" class="ny-input" required autocomplete="email"></label>';
t_auth_page($acc, 'Karibu, ' . strtok($t['name'], ' '), '<form method="post" class="space-y-4">' . csrf_field() . '<input type="hidden" name="k" value="' . e($k) . '">' . $mail . '
  <label class="block"><span class="ny-label">Password</span><input name="password" type="password" class="ny-input" required minlength="8" autocomplete="new-password"></label>
  <label class="block"><span class="ny-label">Type it again</span><input name="password2" type="password" class="ny-input" required></label>
  <button class="ny-btn w-full bg-accent text-accentink !py-3">Save and sign in</button></form>', 'Choose a password for your tenant portal.');
