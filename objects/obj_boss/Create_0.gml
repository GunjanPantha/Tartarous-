speed = 0.5;
base_speed = 0.5;

direction_facing = "down";
attacking = false;
vulnerable = false;

attack_timer = 0;
attack_duration = 60;

vun_timer = 0;
vun_duration = irandom_range(120, 300); // 2–5 sec

attack_cooldown_timer = 0;
next_attack_time = irandom_range(120, 480); // 2–8 sec

attack_range = 25;

global.boss_dead = false;
