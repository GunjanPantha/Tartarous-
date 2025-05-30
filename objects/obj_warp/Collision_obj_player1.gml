if (instance_exists(obj_boss)) {
    exit; 
}
else{
	if (global.boss_dead) {
    room_goto(targetRoom);
    if (instance_exists(obj_player1)) {
        obj_player1.x = targetX;
        obj_player1.y = targetY;
    }
} 
else {
    // Create a popup message that will disappear
    // First, calculate the size of the popup
    var message = "You need to defeat the boss first";
    var padding = 20; // Padding around the text
    var text_width = string_width(message);
    var text_height = string_height(message);
    var box_width = text_width + padding * 2;
    var box_height = text_height + padding * 2;
    
    // Center the popup on screen
    var box_x1 = (room_width / 2) - (box_width / 2);
    var box_y1 = (room_height / 2) - (box_height / 2);
    var box_x2 = box_x1 + box_width;
    var box_y2 = box_y1 + box_height;
    
    // Draw the popup background with a semi-transparent black background
    draw_set_alpha(0.8);
    draw_set_color(c_black);
    draw_rectangle(box_x1, box_y1, box_x2, box_y2, false);
    
    // Draw border for the popup
    draw_set_alpha(1);
    draw_set_color(c_white);
    draw_rectangle(box_x1, box_y1, box_x2, box_y2, true);
    
    // Draw the text
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text(room_width / 2, room_height / 2, message);
    
    // Reset drawing properties
    draw_set_alpha(1);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    
    // Make popup disappear after a few seconds
    // You'll need to add this variable in Create event: popup_timer = 0
    // And include this in a Step event:
    /*
    if (popup_timer > 0) {
        popup_timer -= 1;
        if (popup_timer <= 0) {
            // Reset any necessary variables
        }
    }
    */
    
    // Set the timer when you first show the popup
    popup_timer = room_speed * 3; // Show for 3 seconds
}
}



