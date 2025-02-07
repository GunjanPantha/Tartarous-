/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 12E3C334
/// @DnDArgument : "code" "var up = keyboard_check(vk_up);$(13_10)var down = keyboard_check(vk_down);$(13_10)var right = keyboard_check(vk_right);$(13_10)var left = keyboard_check(vk_left);$(13_10)var xinput = right-left;$(13_10)var yinput = down-up;$(13_10)$(13_10)move_and_collide(xinput*playerspeed, yinput*playerspeed, obj_player,4,0,0,-1,-1);"
var up = keyboard_check(vk_up);
var down = keyboard_check(vk_down);
var right = keyboard_check(vk_right);
var left = keyboard_check(vk_left);
var xinput = right-left;
var yinput = down-up;

move_and_collide(xinput*playerspeed, yinput*playerspeed, obj_player,4,0,0,-1,-1);