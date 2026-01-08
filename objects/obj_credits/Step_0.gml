alpha = lerp(alpha, fade, inc);

if((gamepad_button_check_pressed(0,gp_start) || keyboard_check_pressed(vk_escape)) && !instance_exists(obj_diamond)){
	with(instance_create_layer(0,0,"transicao", obj_diamond)){
		xpos = -16;
		ypos = 146;
		player=false;
		roomGoto = rm_menu;
	}	
}