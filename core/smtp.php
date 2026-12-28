<?php
/** SMTP sending through curl. Secrets live in config/mail.local.php, which is never committed. */
function smtp_config(): array {
    $f = NY_ROOT . '/config/mail.local.php';
    return is_file($f) ? (array)require $f : [];
}

/** Returns null when sent, otherwise the error text. */
function smtp_send(array $c, string $to, string $subject, string $html, string $fromName): ?string {
    $word = fn(string $s) => '=?UTF-8?B?' . base64_encode(str_replace(["\r", "\n"], ' ', $s)) . '?=';
    $from = $c['from']; $port = (int)($c['port'] ?? 465);
    $msg = implode("\r\n", array_filter([
        'Date: ' . date('r'), 'From: ' . $word($fromName) . " <$from>", "To: <$to>",
        !empty($c['reply_to']) ? 'Reply-To: <' . $c['reply_to'] . '>' : null,
        'Subject: ' . $word($subject), 'Message-ID: <' . bin2hex(random_bytes(12)) . '@' . substr(strrchr($from, '@'), 1) . '>',
        'MIME-Version: 1.0', 'Content-Type: text/html; charset=UTF-8', 'Content-Transfer-Encoding: base64',
    ])) . "\r\n\r\n" . chunk_split(base64_encode($html));
    $stream = fopen('php://temp', 'r+'); fwrite($stream, $msg); rewind($stream);
    $ch = curl_init(($port === 465 || $port === 2465 ? 'smtps://' : 'smtp://') . $c['host'] . ':' . $port);
    curl_setopt_array($ch, [CURLOPT_USERNAME => $c['user'], CURLOPT_PASSWORD => $c['pass'], CURLOPT_USE_SSL => CURLUSESSL_ALL,
        CURLOPT_MAIL_FROM => "<$from>", CURLOPT_MAIL_RCPT => ["<$to>"], CURLOPT_UPLOAD => true, CURLOPT_INFILE => $stream,
        CURLOPT_RETURNTRANSFER => true, CURLOPT_CONNECTTIMEOUT => 8, CURLOPT_TIMEOUT => 20]);
    $ok = curl_exec($ch) !== false; $err = $ok ? null : (curl_error($ch) ?: 'SMTP error ' . curl_errno($ch));
    curl_close($ch); fclose($stream);
    return $err;
}
