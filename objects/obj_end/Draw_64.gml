if(!instance_exists(obj_diamond)) startMove = true
draw_set_font(fnt_popup);
draw_set_halign(fa_center);
draw_text(textoX, display_get_gui_height()*.5,string_concat("Under Construction\nThanks for Playing"));
draw_set_halign(-1);
draw_set_font(-1);
