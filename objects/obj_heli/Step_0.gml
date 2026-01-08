if(global.paused){
	image_speed=0;
	return;
}else{
	image_speed=1;	
}

if(obj_gameManager.player_chegando) return;


switch(state){
	case "andando":
		x += vel_x
		
		if(point_distance(x,y,obj_player.x,obj_player.y) < 150)
		{
			vel_x = 0;
			state = "pensando";
		}
		break
	case "pensando":
		wait_time--;
		var _player = point_direction(x,y,obj_player.x,obj_player.y)
		if(wait_time <= 0)
		{
			vel_x = lengthdir_x(4, _player);	
			vel_y = lengthdir_y(4, _player);	
			state = "atacando"
		}
		break;
	case "atacando":
		x += vel_x
		y += vel_y;
		ataquei=true;
		break;
}