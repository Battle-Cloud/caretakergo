-- Run once on an existing database.
ALTER TABLE ppt_properties ADD COLUMN layout MEDIUMTEXT NULL AFTER floors;
ALTER TABLE ppt_units MODIFY unit_type ENUM('single','bedsitter','one_bed','two_bed','three_bed','shop','other','penthouse','office') NOT NULL DEFAULT 'one_bed';
