<?php
/** Tenant sign-in: email + password. No landlord code needed. */
define('NY_APP', 'tenant');
require dirname(__DIR__) . '/core/bootstrap.php';
require NY_ROOT . '/layout/tenant_auth.php';
if (tenant_me()) redirect(url('t/'));
$login = '';
if (is_post()) {
    verify_csrf();
    $pick = $_SESSION['tenant_pick'] ?? [];
    if (($id = (int)input('pick')) && in_array($id, $pick, true)) {
        tenant_start_session(one("SELECT * FROM ppt_tenants WHERE id = ?", [$id])); redirect(url('t/'));
    }
    $login = (string)input('login'); $pw = (string)($_POST['password'] ?? '');
    if (!rate_limit('tlogin:' . client_ip(), 15, 900)) flash('error', 'Too many tries. Wait 15 minutes.');
    else {
        $ok = array_values(array_filter(tenants_by_login($login), fn($t) => $t['portal_password_hash'] && password_verify($pw, $t['portal_password_hash'])));
        $live = array_values(array_filter($ok, fn($t) => $t['portal_status'] === 'active'));
        if (!$ok) flash('error', 'Wrong email or password. First time? Use "Set or reset my password".');
        elseif (!$live) flash('error', 'Your access has been paused by the landlord.');
        elseif (count($live) === 1) { tenant_start_session($live[0]); redirect(url('t/')); }
        else { // the same person rents from more than one landlord
            $_SESSION['tenant_pick'] = array_map(fn($t) => (int)$t['id'], $live);
            t_auth_page(null, 'Which home?', '<form method="post" class="space-y-3">' . csrf_field() . implode('', array_map(fn($t) => '<button name="pick" value="' . (int)$t['id'] . '" class="ny-btn-ghost w-full">' . e($t['landlord']) . '</button>', $live)) . '</form>');
        }
    }
}
t_auth_page(null, 'Sign in', '<form method="post" class="space-y-4">' . csrf_field() . '
  <label class="block"><span class="ny-label">Email or phone number</span><input name="login" class="ny-input" value="' . e($login) . '" required autofocus autocapitalize="none" autocomplete="username"></label>
  <label class="block"><span class="ny-label">Password</span><input name="password" type="password" class="ny-input" required autocomplete="current-password"></label>
  <button class="ny-btn w-full bg-accent text-accentink !py-3">Sign in</button>
  <p class="text-sm text-center"><a class="underline font-bold" href="' . e(url('t/forgot.php')) . '">First time or forgot? Set or reset my password</a></p></form>', 'Your bills, receipts and more.');
