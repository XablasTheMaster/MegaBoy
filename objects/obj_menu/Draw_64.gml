if(room == rm_gameOver) return;
if(room == rm_credits) return;

var screen_w = display_get_gui_width();
if(menu){
	draw_set_color(c_black);
	draw_rectangle(screen_w - 256, 64, screen_w-10, display_get_gui_height()-128, false);
	draw_set_color(c_white);
	draw_rectangle(screen_w - 256, 64, screen_w-10, display_get_gui_height()-128, true);
	draw_rectangle(screen_w - 256, 85, screen_w-10, display_get_gui_height()-128, true);
	draw_set_color(-1);

	draw_set_font(fnt_menu);
	draw_set_halign(fa_center);
	draw_text(screen_w - 128, 64, string_concat("Menu"));
	draw_set_halign(-1);
	draw_text(screen_w - 256, 87, string_concat("vidas: ", global.vidas));
	draw_text(screen_w - 256, 110, string_concat("vidas: ", global.paused));
	draw_set_font(-1);
}else{
	draw_set_color(c_black);
	draw_rectangle(14, 28, 50, 219, false);
	if(instance_exists(obj_player)){
		for(var _i = 0; _i < obj_player.hp; _i++)
		{
			draw_sprite(spr_life, 0, 16, 32 + (8  * _i))	
		}
	}
	draw_set_color(-1);

}