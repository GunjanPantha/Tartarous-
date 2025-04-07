//draw hearts
var xx = 0;
var yy = 0;
for (var i = 0; i < hearts; i += 1) {
	draw_sprite(spr_boss_full, 0, xx, yy);
	xx += heart_width + heart_spacing;
	}