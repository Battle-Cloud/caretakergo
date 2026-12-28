<?php
if (!can_manage()) { $GLOBALS['__forbidden'] = true; return; }
require_once NY_ROOT . '/core/layout.php';
$prop = one("SELECT * FROM ppt_properties WHERE id = ? AND account_id = ?", [(int)($_GET['property'] ?? 0), $acc['id']]);
if (!$prop) { echo '<div class="ny-alert-error">Building not found.</div>'; return; }
$title = 'Building layout'; $subtitle = e($prop['name']);
include NY_ROOT . '/app/partials/builder.php';
