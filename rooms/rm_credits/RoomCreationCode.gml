instance_destroy(obj_player);
if(instance_exists(obj_playerCredits)){
	with(instance_create_layer(obj_playerCredits.x,obj_playerCredits.y,"enemys",obj_camera))
	{
		follow = obj_playerCredits;
	}
}
obj_gameManager.player_chegando=false;