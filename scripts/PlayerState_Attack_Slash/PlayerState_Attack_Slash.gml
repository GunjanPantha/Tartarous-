xspd = 0;
yspd = 0;

//Start of Attack
if (sprite_index != spr_Slash) 
{
		sprite_index = spr_Slash;
		image_index = 0;
		ds_list_clear(hitByAttack);
}

//Use attack hitbox and check for hits