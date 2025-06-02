
speed = 0.5;
base_speed = 0.5;
direction_facing = "down";
attacking = false;
vulnerable = false;

attack_timer = 0;
attack_duration = 60;

vun_timer = 0;
vun_duration = irandom_range(120, 300);
attack_cooldown_timer = 0;
next_attack_time = irandom_range(120, 480);

shield_radius = 32; // <-- define here
attack_range = shield_radius;

shield = instance_create_layer(x, y, layer, obj_boss_shield);
shield.boss = id;
shield.shield_radius = shield_radius;

if (!variable_global_exists("boss_dead")) {
    global.boss_dead = false;
}