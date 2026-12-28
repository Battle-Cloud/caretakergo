<?php
/** Usage: php database/mail_test.php you@example.com */
if (PHP_SAPI !== 'cli') { http_response_code(404); exit; }
define('NY_APP', 'cli');
require dirname(__DIR__) . '/core/bootstrap.php';
$c = smtp_config();
if (empty($c['pass'])) exit("config/mail.local.php is missing, unreadable or has no 'pass'.\n");
if (empty($argv[1])) exit("Give an email address.\n");
$err = smtp_send($c, $argv[1], 'Caretaker Go test', '<p>Email is working.</p>', 'Caretaker Go');
echo $err ? "FAILED: $err\n" : "Sent.\n";
