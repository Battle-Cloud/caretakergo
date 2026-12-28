<?php
/** Public logo for email headers: the landlord's own logo, else Caretaker Go's. */
define('NY_APP', 'app');
require __DIR__ . '/core/bootstrap.php';
$p = (string)val("SELECT logo_path FROM acc_accounts WHERE id = ?", [(int)($_GET['a'] ?? 0)]);
$f = $p !== '' ? upload_abs($p) : '';
$type = is_file($f) ? (string)mime_content_type($f) : '';
if (!in_array($type, ['image/png', 'image/jpeg', 'image/webp'], true)) { $f = __DIR__ . '/assets/img/logo-mark.png'; $type = 'image/png'; }
header('Content-Type: ' . $type);
header('Cache-Control: public, max-age=86400');
readfile($f);
