<?php
/** Outgoing SMS / email (simulated & logged until a gateway is configured) and in-app notifications. */
function sms_live(): bool { return config('sms.provider') === 'africastalking' && config('sms.api_key'); }
function has_channel(int $tenantId): bool { return sms_live() || (bool)val("SELECT email FROM ppt_tenants WHERE id = ?", [$tenantId]); }
function require_email(int $tenantId): void { if (!has_channel($tenantId)) throw new RuntimeException('This tenant has no email address. Use the WhatsApp button, or add their email.'); }
/** Until SMS is switched on, a tenant's text message goes to their email instead. */
function email_instead(?int $accountId, ?int $tenantId, string $body, string $kind): void {
    if (!$tenantId || $kind === 'bill') return; // bills already have their own email
    $to = val("SELECT email FROM ppt_tenants WHERE id = ? AND account_id = ?", [$tenantId, $accountId]);
    if (!$to) return;
    $subjects = ['reminder' => 'Rent balance reminder', 'receipt' => 'Payment received', 'notice' => 'New notice', 'repair' => 'Update on your repair', 'portal_invite' => 'Create your tenant account', 'portal_otp' => 'Your sign-in code'];
    $html = preg_replace('~https?://[^\s<]+~', '<a href="$0">$0</a>', e($body));
    send_email($accountId, $to, $subjects[$kind] ?? 'A message for you', '<p>' . nl2br($html) . '</p>', $kind, $tenantId);
}
function send_sms(?int $accountId, ?string $to, string $body, string $kind = 'general', ?int $tenantId = null): void {
    $to = normalize_phone($to); if (!$to) return;
    if (!sms_live()) { email_instead($accountId, $tenantId, $body, $kind); return; }
    $status = 'simulated';
    if (sms_live()) {
        $ch = curl_init('https://api.africastalking.com/version1/messaging');
        curl_setopt_array($ch, [CURLOPT_POST => true, CURLOPT_RETURNTRANSFER => true, CURLOPT_TIMEOUT => 15, CURLOPT_HTTPHEADER => ['apiKey: ' . config('sms.api_key'), 'Accept: application/json'],
            CURLOPT_POSTFIELDS => http_build_query(['username' => config('sms.username'), 'to' => $to, 'message' => $body, 'from' => config('sms.sender_id') ?: null])]);
        $ok = curl_exec($ch); $code = curl_getinfo($ch, CURLINFO_HTTP_CODE); curl_close($ch); $status = $ok !== false && $code < 300 ? 'sent' : 'failed';
    }
    insert('ops_messages', ['account_id' => $accountId, 'channel' => 'sms', 'to_address' => $to, 'body' => mb_substr($body, 0, 1000), 'kind' => $kind, 'tenant_id' => $tenantId, 'status' => $status]);
}
function send_email(?int $accountId, ?string $to, string $subject, string $html, string $kind = 'general', ?int $tenantId = null): void {
    if (!$to || !filter_var($to, FILTER_VALIDATE_EMAIL)) return;
    $acc = $accountId ? account($accountId) : null;
    $brand = $acc['color_primary'] ?? '#0D98FF'; $name = $acc['name'] ?? 'Caretaker Go';
    $body = '<!doctype html><html><body style="margin:0;background:#ECF1F7;font-family:Segoe UI,Arial,sans-serif;color:#0A0E14"><table width="100%" cellpadding="0" cellspacing="0" style="padding:24px 0"><tr><td align="center">'
        . '<table width="580" cellpadding="0" cellspacing="0" style="max-width:580px;background:#fff;border-radius:10px;overflow:hidden;border:1px solid #E2E8F0"><tr><td style="height:6px;background:' . $brand . '"></td></tr>'
        . '<tr><td style="padding:18px 26px;font-size:20px;font-weight:800"><img src="' . e(abs_url('logo.php', ['a' => (int)$accountId])) . '" alt="" height="40" style="height:40px;width:auto;vertical-align:middle;margin-right:10px">' . e($name) . '</td></tr><tr><td style="padding:0 26px 26px;font-size:15px;line-height:1.6">' . $html . '</td></tr>'
        . '<tr><td style="padding:14px 26px;background:#F4F7FB;color:#647080;font-size:12px">Sent with Caretaker Go</td></tr></table></td></tr></table></body></html>';
    $status = 'simulated';
    $smtp = smtp_config();
    if (!empty($smtp['pass'])) {
        static $last = 0.0; // stay under the mail provider's rate limit in bulk runs
        if (($wait = 0.6 - (microtime(true) - $last)) > 0) usleep((int)($wait * 1e6));
        $last = microtime(true);
        $err = smtp_send($smtp, $to, $subject, $body, $name);
        if ($err) error_log('Email failed: ' . $err);
        $status = $err ? 'failed' : 'sent';
    }
    insert('ops_messages', ['account_id' => $accountId, 'channel' => 'email', 'to_address' => $to, 'subject' => mb_substr($subject, 0, 160), 'body' => $body, 'kind' => $kind, 'tenant_id' => $tenantId, 'status' => $status]);
}
function notify_account(int $accountId, string $title, ?string $body = null, string $icon = 'fa-bell', ?string $link = null, ?int $userId = null): void {
    insert('acc_notifications', ['account_id' => $accountId, 'user_id' => $userId, 'title' => mb_substr($title, 0, 160), 'body' => $body ? mb_substr($body, 0, 255) : null, 'icon' => $icon, 'link_url' => $link]);
}
function unread_count(): int { return (int)val("SELECT COUNT(*) FROM acc_notifications WHERE account_id = ? AND (user_id IS NULL OR user_id = ?) AND read_at IS NULL", [acc_id(), me()['id'] ?? 0]); }
