with(other){
	if(imune_time <= 0 ){
		flash=4;	
		hp-=other.dmg;
		velv=-1
		imune_time=imune_timer;
	}
}
instance_destroy();