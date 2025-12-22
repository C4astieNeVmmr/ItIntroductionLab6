a = keyboard_check(ord("A"));
d = keyboard_check(ord("D"));
space = keyboard_check(vk_space);
hspd = (d - a) * player_move_speed;
if (hspd == 0){
	sprite_index = spr_player_idle;
} else {
	sprite_index = spr_player_run;
}


if (place_meeting(x,y + 2,obj_wall)){
	if (space){
		vspd = player_jump_speed;
	}
} else {
	vspd += player_gravity;
	sprite_index = spr_player_jump;
}


move_and_collide(hspd, vspd, obj_wall, 4, 0, 0, player_move_speed, player_jump_speed);
if (x != mouse_x){
	image_xscale = sign(mouse_x - x);
}
