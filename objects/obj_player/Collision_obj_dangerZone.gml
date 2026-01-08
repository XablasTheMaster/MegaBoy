show_debug_message("segui");
obj_camera.follow = other;
show_debug_message("chequei");

if(!instance_exists((obj_diamond))){
	show_debug_message("criei");

	with(instance_create_layer(0,0,"transicao", obj_diamond))
	{
		show_debug_message("sla");

		xpos = -16;
		ypos = 146;
		roomGoto = room;
		show_debug_message("uaua");

	}
}