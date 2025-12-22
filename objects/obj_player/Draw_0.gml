if (mouse_x > x){
	draw_self();
	dir_to_mouse = point_direction(x-20, y-68,mouse_x,mouse_y);
	draw_sprite_ext(spr_player_weapon, -1, x-20, y-68,1, 1,dir_to_mouse,c_white,1);
} else {
	draw_self();
	dir_to_mouse = point_direction(x, y-68,mouse_x,mouse_y);
	draw_sprite_ext(spr_player_weapon, -1, x, y-68,1, -1,dir_to_mouse,c_white,1);
}