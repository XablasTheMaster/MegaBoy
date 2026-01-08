if(global.paused) return;

if(y > room_height + sprite_height * .5 && !instance_exists(obj_diamond)) {
	with(instance_create_layer(x,y,"transicao",obj_diamond))
	{
		xpos = 0;
		ypos = 0;
		roomGoto = rm_gameOver;
		player=false;
	}
}


var chao = place_meeting(x,y+1,obj_block);
velv += grv;	

if(!chao)
{
	sprite_index = spr_player_jumping
}

y+=velv;