<?php
/** Old sign-up address: now handled by the emailed password link. */
define('NY_APP', 'tenant');
require dirname(__DIR__) . '/core/bootstrap.php';
redirect(url('t/forgot.php'));
