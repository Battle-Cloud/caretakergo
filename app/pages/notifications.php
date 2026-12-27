<?php
$rows = all("SELECT * FROM acc_notifications WHERE account_id = ? AND (user_id IS NULL OR user_id = ?) ORDER BY id DESC LIMIT 100", [$acc['id'], $me['id']]);
// Opening the page counts as reading. $rows was fetched first, so new ones stay highlighted this time.
if ($rows && !impersonating()) q("UPDATE acc_notifications SET read_at = NOW() WHERE account_id = ? AND (user_id IS NULL OR user_id = ?) AND read_at IS NULL", [$acc['id'], $me['id']]);
$title = 'Notifications';
$actions = $rows ? '<button class="ny-btn-ghost" data-action="' . e(url('app/api.php', ['r' => 'notifications-clear'])) . '" data-confirm="Clear all notifications?"><i class="fa-solid fa-trash-can"></i>Clear all</button>' : '';
?>
<div class="ny-panel divide-y divide-line max-w-3xl"><?php foreach ($rows as $n): ?>
<div class="flex items-center hover:bg-surface2/50 <?= $n['read_at'] ? '' : 'bg-accent/[.05]' ?>">
  <a href="<?= e($n['link_url'] ?: '#') ?>" class="flex flex-1 min-w-0 gap-3 p-4"><span class="grid h-9 w-9 shrink-0 place-items-center rounded-md bg-accent/10 text-accent"><i class="fa-solid <?= e($n['icon'] ?: 'fa-bell') ?>"></i></span><span class="flex-1 min-w-0"><b class="block text-sm"><?= e($n['title']) ?></b><span class="text-xs text-muted"><?= e((string)$n['body']) ?></span></span><span class="text-[11px] text-muted whitespace-nowrap"><?= time_ago($n['created_at']) ?></span></a>
  <button type="button" class="ny-icon-btn shrink-0 mr-2" data-action="<?= e(url('app/api.php', ['r' => 'notifications-clear'])) ?>" data-payload='{"id":<?= (int)$n['id'] ?>}' aria-label="Clear notification" title="Clear"><i class="fa-solid fa-xmark text-xs"></i></button>
</div><?php endforeach; ?>
<?= $rows ? '' : ui_empty('fa-bell', 'Nothing yet') ?></div>
