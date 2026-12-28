<?php /* expects $prop; optional $next */
require_once NY_ROOT . '/core/layout.php';
$cfg = ['floors' => layout_load($prop), 'units' => UNIT_TYPES, 'spaces' => SPACE_TYPES]; ?>
<form data-ajax="<?= e(url('app/api.php', ['r' => 'save-layout'])) ?>" id="bld" data-cfg="<?= e(json_encode($cfg)) ?>">
  <input type="hidden" name="property_id" value="<?= (int)$prop['id'] ?>"><input type="hidden" name="layout">
  <input type="hidden" name="next" value="<?= e($next ?? page('units', ['property' => $prop['id']])) ?>">
  <details class="ny-panel p-4 mb-4" <?= $cfg['floors'] ? '' : 'open' ?>><summary class="font-extrabold cursor-pointer">Quick start: same on every floor</summary>
    <p class="text-sm text-muted my-2">Fill in the typical floor, then change the ones that differ.</p>
    <div class="grid grid-cols-2 md:grid-cols-3 gap-3">
      <?= ui_field('Floors (incl. ground)', ui_input('q_floors', 4, 'number', 'min="1" max="60"')) . ui_field('Units per floor', ui_input('q_per', 4, 'number', 'min="1" max="80"'))
        . ui_field('Type', ui_select('q_type', ui_kv_options(UNIT_TYPES, 'one_bed'))) . ui_field('Rent (KSh)', ui_input('q_rent', 12000, 'number', 'min="0"'))
        . ui_field('Deposit (KSh)', ui_input('q_dep', 12000, 'number', 'min="0"')) . ui_field('Numbering', ui_select('q_style', ui_kv_options(['floors' => 'G01 … 101', 'letters' => 'A1 … B1', 'numbers' => '101 … 201']))) ?>
    </div><button type="button" class="ny-btn-ghost mt-3" data-b="quick">Draw this building</button>
  </details>
  <div class="grid lg:grid-cols-2 gap-4 items-start">
    <div class="lg:order-2 lg:sticky lg:top-20"><div class="ny-panel p-3 max-h-[45vh] lg:max-h-[75vh] overflow-auto" id="bld-draw"></div><p class="text-sm font-semibold mt-2" id="bld-sum"></p></div>
    <div><div id="bld-floors" class="space-y-2"></div><button type="button" class="ny-btn-ghost mt-3" data-b="floor">+ Add floor on top</button></div>
  </div>
  <div class="flex justify-end mt-4"><button class="ny-btn-accent">Save building</button></div>
</form>
<?php page_script('<script src="' . asset('js/builder.js') . '"></script>'); ?>
