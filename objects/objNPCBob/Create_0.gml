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
