/// @DnDAction : YoYo Games.Common.Execute_Code
/// @DnDVersion : 1
/// @DnDHash : 12E3C334
/// @DnDArgument : "code" "var up = keyboard_check(ord("W"));$(13_10)var down = keyboard_check(ord("S"));$(13_10)var right = keyboard_check(ord("D"));$(13_10)var left = keyboard_check(ord("A"));$(13_10)var xinput = right-left;$(13_10)var yinput = down-up;$(13_10)$(13_10)move_and_collide(xinput*playerspeed, yinput*playerspeed, obj_player,4,0,0,-1,-1);"
var up = keyboard_check(ord("W"));
var down = keyboard_check(ord("S"));
var right = keyboard_check(ord("D"));
var left = keyboard_check(ord("A"));
var xinput = right-left;
var yinput = down-up;

move_and_collide(xinput*playerspeed, yinput*playerspeed, obj_player,4,0,0,-1,-1);