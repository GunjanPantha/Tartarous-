hearts = 3; //starts with 3 hearts
heart_width = sprite_get_width(spr_heart_full); //width of a heart sprite
heart_spacing = 4; //spacing between hearts

function lose_heart() {
    if (hearts > 0) {
        hearts -= 1;
    }
}

// Draw 