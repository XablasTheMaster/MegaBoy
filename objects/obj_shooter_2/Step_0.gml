if(global.paused) return;

if(obj_gameManager.player_chegando) return;

shoot_time--;



if(shoot_time <= 0)
{
	shoot_time = shoot_timer
	with(instance_create_layer(x,y,"bullets", obj_shootEnemy))
	{
		direction = other.dir;
		image_angle=direction;
		speed = 10;
		dmg=other.dmg_shoot;
	}
	
}