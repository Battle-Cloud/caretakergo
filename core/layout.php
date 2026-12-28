<?php
/** Building layout: floors defined one by one. Rentable units live in ppt_units; unbilled spaces only in ppt_properties.layout. */

const SPACE_TYPES = ['parking' => 'Parking', 'store' => 'Store', 'caretaker' => "Caretaker's room", 'common' => 'Common area'];

/** Saved floor order merged with the live units, ground first. */
function layout_load(array $prop): array {
    $units = [];
    foreach (all("SELECT id, unit_no, unit_type, rent, deposit, floor_no, floor_label FROM ppt_units WHERE property_id = ? AND account_id = ? ORDER BY floor_no, LENGTH(unit_no), unit_no", [$prop['id'], acc_id()]) as $u) $units[$u['id']] = $u;
    $item = fn($u) => ['id' => (int)$u['id'], 'no' => $u['unit_no'], 'type' => $u['unit_type'], 'rent' => (float)$u['rent'], 'deposit' => (float)$u['deposit']];
    $saved = json_decode((string)($prop['layout'] ?? ''), true) ?: [];
    $floors = []; $used = [];
    foreach ($saved as $i => $f) {
        $floors[$i] = ['name' => $f['name'], 'items' => []];
        foreach ($f['items'] as $it) {
            if (isset($it['space'])) $floors[$i]['items'][] = ['no' => $it['no'], 'type' => $it['space']];
            elseif (isset($units[$it['id']]) && (int)$units[$it['id']]['floor_no'] === $i) { $floors[$i]['items'][] = $item($units[$it['id']]); $used[$it['id']] = 1; }
        }
    }
    $names = [];
    foreach ($units as $id => $u) {
        if (isset($used[$id])) continue;
        $i = max(0, (int)$u['floor_no']);
        $floors[$i] ??= ['name' => '', 'items' => []];
        $floors[$i]['items'][] = $item($u);
        if ($u['floor_label']) $names[$i][] = $u['floor_label'];
    }
    if (!$floors) return [];
    $out = [];
    for ($i = 0, $top = max(array_keys($floors)); $i <= $top; $i++) {
        $f = $floors[$i] ?? ['name' => '', 'items' => []];
        if ($f['name'] === '' && !empty($names[$i])) { $c = array_count_values($names[$i]); arsort($c); $f['name'] = (string)array_key_first($c); }
        $f['name'] = $f['name'] ?: ($i ? "Floor $i" : 'Ground floor');
        $out[] = $f;
    }
    return $out;
}

/** Make the building match the submitted floors (ground first). All or nothing. Returns the unit count. */
function layout_save(int $pid, array $floors): int {
    $acc = acc_id();
    $fail = fn(string $m) => throw new ValidationError(['layout' => $m], $m);
    if (!$floors || count($floors) > 60) $fail('Define between 1 and 60 floors.');
    $clean = []; $names = []; $nos = []; $ids = [];
    $mine = array_map('intval', col("SELECT id FROM ppt_units WHERE property_id = ? AND account_id = ?", [$pid, $acc]));
    foreach (array_values($floors) as $i => $f) {
        $name = mb_substr(trim((string)($f['name'] ?? '')), 0, 30);
        if ($name === '' || isset($names[mb_strtolower($name)])) $fail('Give every floor its own name.');
        $names[mb_strtolower($name)] = 1; $items = [];
        foreach ((array)($f['items'] ?? []) as $it) {
            $no = mb_substr(trim((string)($it['no'] ?? '')), 0, 20); $type = (string)($it['type'] ?? '');
            if ($no === '') $fail("Every space on $name needs a name.");
            if (isset(SPACE_TYPES[$type])) { $items[] = ['space' => $type, 'no' => $no]; continue; }
            if (!isset(UNIT_TYPES[$type])) $fail("Choose a type for $no.");
            $no = mb_strtoupper($no); $rent = (float)($it['rent'] ?? 0); $id = (int)($it['id'] ?? 0);
            if (isset($nos[$no])) $fail("$no is used twice.");
            if ($rent <= 0 || $rent > 99999999) $fail("Enter the rent for $no.");
            if ($id && (!in_array($id, $mine, true) || isset($ids[$id]))) $fail('The building changed. Reload and try again.');
            $nos[$no] = 1; if ($id) $ids[$id] = 1;
            $items[] = ['id' => $id, 'no' => $no, 'type' => $type, 'rent' => $rent, 'deposit' => max(0, min(99999999, (float)($it['deposit'] ?? 0)))];
        }
        if (count($items) > 80) $fail("$name has too many spaces (80 at most).");
        $clean[] = ['name' => $name, 'items' => $items];
    }
    if (count($nos) > 1500) $fail('That is more than 1,500 units.');
    return tx(function () use ($pid, $acc, $clean, $mine, $ids, $nos, $fail) {
        foreach (array_diff($mine, array_keys($ids)) as $gone) {
            foreach (['ppt_tenancies', 'bil_invoices', 'ppt_readings', 'ops_requests', 'ops_expenses'] as $t)
                if (val("SELECT 1 FROM $t WHERE unit_id = ? LIMIT 1", [$gone])) $fail(val("SELECT unit_no FROM ppt_units WHERE id = ?", [$gone]) . ' has history (tenant, bills or records), so it can\'t be removed or made unbilled.');
            q("DELETE FROM ppt_units WHERE id = ? AND account_id = ?", [$gone, $acc]);
        }
        // park old names first so two units can swap numbers without clashing
        q("UPDATE ppt_units SET unit_no = CONCAT('~', id) WHERE property_id = ? AND account_id = ?", [$pid, $acc]);
        foreach ($clean as $i => &$f) {
            foreach ($f['items'] as &$it) {
                if (isset($it['space'])) continue;
                $row = ['unit_no' => $it['no'], 'unit_type' => $it['type'], 'rent' => $it['rent'], 'deposit' => $it['deposit'], 'floor_no' => $i, 'floor_label' => $f['name']];
                if ($it['id']) update('ppt_units', $row, 'id = :id AND account_id = :a', ['id' => $it['id'], 'a' => $acc]);
                else $it['id'] = insert('ppt_units', $row + ['account_id' => $acc, 'property_id' => $pid]);
                $it = ['id' => $it['id']];
            }
            unset($it);
        }
        unset($f);
        q("UPDATE ppt_properties SET floors = ?, layout = ? WHERE id = ? AND account_id = ?", [count($clean), json_encode($clean), $pid, $acc]);
        return count($nos);
    });
}
