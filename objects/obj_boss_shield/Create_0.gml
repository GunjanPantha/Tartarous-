// Who this shield is attached to
boss = obj_boss;
visible = true;

// New: pre-calculate shield radius safely
shield_radius = 20; // default backup value
if (instance_exists(boss)) {
    shield_radius = boss.shield_radius;
}