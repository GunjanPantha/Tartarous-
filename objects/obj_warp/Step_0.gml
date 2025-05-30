if (variable_global_exists("boss_dead") && global.boss_dead) {
	active = true;
	
	
}else{
	active = false;
	

}

if (instance_exists(obj_boss)) {
    // Boss is alive → make teleporter invisible and no‐collision
    visible    = false;
    mask_index = -1;
}
else {
    // Boss is dead → teleporter on
    visible    = true;
    mask_index = sprite_index;  
}