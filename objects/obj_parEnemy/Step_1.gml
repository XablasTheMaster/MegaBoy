if(global.paused){
	image_speed=0;
	return;
}else{
	image_speed=1;	
}

if(obj_gameManager.player_chegando) return;

if(hp <= 0)
{
	instance_create_layer(x,y,"explosion", obj_explosion);
	with(instance_create_layer(x,y,layer,obj_popup))
	{
		texto = other.points	
	}
	global.score += points;
	instance_destroy();
}