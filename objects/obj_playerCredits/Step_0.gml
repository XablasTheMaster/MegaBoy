x += 2;

if(x >= room_width + sprite_width * .5 && !instance_exists(obj_diamond)) 
{
	with(instance_create_layer(x,y,"transicao", obj_diamond))	
	{
		xpos = -16;
		ypos = 146;
		roomGoto = rm_lvl1;
	}
}