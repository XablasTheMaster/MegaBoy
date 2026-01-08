time_fade--;
index = clamp(index,0, array_length(credits)-1);
draw_set_alpha(alpha);
draw_set_halign(fa_center)
draw_set_font(fnt_menu);
draw_text(x+70,y-40,credits[index]);
draw_set_halign(-1)
draw_set_font(-1);
draw_set_alpha(1);

if(time_fade <= 0 && index < array_length(credits)-1)
{
	fade = 0;
	if(alpha <= .1)
	{
		index++;
		fade=1;
		time_fade=timer_fade;
	}
}