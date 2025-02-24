var xx = room_width - heart_width; //make the heart on the right side of the screen
var yy = 0; //make the heart top of the screen

//looop through the hearts
for (var i = 0; i < hearts; i += 1) {
    if (i + 1 <= hearts) {
		//full heart
        draw_sprite(spr_heart_full, 0, xx, yy);
    } else if (i + 0.5 <= hearts) {
		//half heart
        draw_sprite(spr_heart_half, 0, xx, yy);
    }
    xx -= heart_width + heart_spacing; //move left if a new heart is added
}