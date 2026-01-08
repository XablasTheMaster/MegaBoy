if(room==rm_menu) return;
if(room == rm_credits) return;


if(room != rm_gameOver){
	draw_set_font(fnt_popup)
	draw_text(x,y,string_concat("Score: ", global.score));
	draw_set_font(-1)
}else if(!instance_exists(obj_diamond)){
	startMove = true;
	draw_set_font(fnt_popup);
	draw_set_halign(fa_center);
	draw_text(textoX, display_get_gui_height()*.5,string_concat("Score: ", global.score));
	draw_text(textoX, display_get_gui_height()*.5 + 20,"Press Start to Play");
	draw_set_halign(-1);
	draw_set_font(-1);
}