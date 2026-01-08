if(place_meeting(x,y,obj_player) && !instance_exists(obj_diamond))
{
	with(instance_create_layer(x,y,"transicao", obj_diamond))
	{
		xpos = other.xPos;
		ypos = other.yPos;
		roomGoto = other.goto;
		chegando = other.che;
		player = other.pl;
	}
}