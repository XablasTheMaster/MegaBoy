if(global.paused){
	image_speed=0;
	return;
}else{
	image_speed=1;	
}
if(obj_gameManager.player_chegando){
	sprite_index = spr_player_running;
	x += 1;
	if(abs(x-obj_gameManager.startXPos) < 1)
	{
		obj_gameManager.player_chegando = false;	
	}
}

if(hp <= 0)
{
	instance_create_layer(x,y,"explosion", obj_explosion);
	with(instance_create_layer(x,y,layer,obj_playerDead))
	{
		velv = -7;
	}
	instance_destroy()
}