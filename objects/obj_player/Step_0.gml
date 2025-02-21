/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 2D259FEA
/// @DnDArgument : "code" "var up = keyboard_check(ord("W"));$(13_10)var down = keyboard_check(ord("S"));$(13_10)var right = keyboard_check(ord("D"));$(13_10)var left = keyboard_check(ord("A"));$(13_10)var xinput = right - left;$(13_10)var yinput = down - up;$(13_10)$(13_10)if (xinput != 0) {$(13_10)    last_horizontal_direction = xinput;$(13_10)}$(13_10)$(13_10)var move_x = xinput * playerspeed;$(13_10)var move_y = yinput * playerspeed;$(13_10)$(13_10)if (move_x != 0 || move_y != 0) {$(13_10)    move_and_collide(move_x, move_y, obj_player, 4, 0, 0, -1, -1);$(13_10)}$(13_10)$(13_10)if (xinput != 0 || yinput != 0) {$(13_10)    if (xinput > 0) {$(13_10)        sprite_index = playerwalk_right;$(13_10)    } else if (xinput < 0) {$(13_10)        sprite_index = playerwalk_left;$(13_10)    } else if (yinput != 0) {$(13_10)        if (last_horizontal_direction > 0) {$(13_10)            sprite_index = playerwalk_right;$(13_10)        } else {$(13_10)            sprite_index = playerwalk_left;$(13_10)        }$(13_10)    }$(13_10)} else {$(13_10)    sprite_index = playeridle;$(13_10)}"
var up = keyboard_check(ord("W"));
var down = keyboard_check(ord("S"));
var right = keyboard_check(ord("D"));
var left = keyboard_check(ord("A"));
var xinput = right - left;
var yinput = down - up;

if (xinput != 0) {
    last_horizontal_direction = xinput;
}

var move_x = xinput * playerspeed;
var move_y = yinput * playerspeed;

if (move_x != 0 || move_y != 0) {
    move_and_collide(move_x, move_y, obj_player, 4, 0, 0, -1, -1);
}

if (xinput != 0 || yinput != 0) {
    if (xinput > 0) {
        sprite_index = playerwalk_right;
    } else if (xinput < 0) {
        sprite_index = playerwalk_left;
    } else if (yinput != 0) {
        if (last_horizontal_direction > 0) {
            sprite_index = playerwalk_right;
        } else {
            sprite_index = playerwalk_left;
        }
    }
} else {
    sprite_index = playeridle;
}