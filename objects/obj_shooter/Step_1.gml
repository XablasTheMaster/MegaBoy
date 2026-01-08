if(global.paused) return;

if(obj_gameManager.player_chegando) return;

if(hp <= 0)
{
	instance_create_layer(x,y,"explosion", obj_explosion);
	with(instance_create_layer(x,y,layer,obj_popup))
	{
		texto = other.points	
	}
	global.score += points;
	instance_destroy()
}