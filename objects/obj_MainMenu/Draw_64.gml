draw_set_font(fnt_popup);
draw_set_halign(fa_center);

draw_text_transformed(w,(h-h), "Mega Boy", 2,2,0);

draw_set_halign(-1);
draw_set_font(-1);

draw_set_font(fnt_menu);
draw_set_halign(fa_center);
for(var _i=0;_i<array_length(option);_i++)
{
	draw_text(w,h + (25 * _i) + 80 ,option[_i]);	
	if(_i == index)
	{
		draw_set_color(c_red);	
		draw_sprite(spr_choice, 0, w - 30 - (string_length(option[_i]) * 8),h + (25 * _i) + 90)
		draw_text(w,h + (25 * _i) + 80 ,option[_i]);	
		draw_set_color(-1)
	}

}
draw_set_halign(-1);
draw_set_font(-1);
