// Inherit the parent event
event_inherited();

// States
states = {
	idle : {
		left: spr_npc_bob_Left_Idle,
		right: spr_npc_bob_right_idle,
		down: spr_npc_bob_down_idle,
		up: spr_npc_bob_up_idle,

	},
	
	walk : {
		left: spr_npc_bob_left_walk,
		right: spr_npc_bob_right_idle,
		down: spr_npc_bob_down_idle,
		up: spr_npc_bob_up_idle,
	}
}

state = states. idle;




// initialize movement behavior
speed = 0.5;
move_timer = irandom_range(60, 120);
is_moving = true;
move_dir = choose(0, 90, 180, 270); // direction in degrees
