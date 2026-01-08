if(global.paused){
	image_speed=0;
	return;
}else{
	image_speed=1;	
}


repeat(abs(velh)){
	if(place_meeting(x+sign(velh), y, obj_block))
	{
		velh = 0;
		break;
	}else{
		x += sign(velh);
	}	
}	

repeat(abs(velv)){
	if(place_meeting(x, y+sign(velv), obj_block))
	{
		velv = 0;
		break;
	}else{
		y += sign(velv);
	}	
}	

if(velh != 0) image_xscale = sign(velh);