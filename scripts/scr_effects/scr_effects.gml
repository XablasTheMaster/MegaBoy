function effect_flash(){
	draw_self();

	if(flash > 0){
		flash--;
		shader_set(shd_flash);
		draw_self();
		shader_reset();
	}
}

function effect_knocback(dir, len){
	velh += lengthdir_x(len, dir);
	velv += lengthdir_y(len,dir)-len;
}

function effect_wave(_from, _to, _duration, _offsset = 0) 
{
	// Returns a value that will wave back and forth between [from-to] over [duration] seconds
	// Examples
	//      image_angle = Wave(-45,45,1,0)  -> rock back and forth 90 degrees in a second
	//      x = Wave(-10,10,0.25,0)         -> move left and right quickly
 
	// Or here is a fun one! Make an object be all squishy!! ^u^
	//      image_xscale = Wave(0.5, 2.0, 1.0, 0.0)
	//      image_yscale = Wave(2.0, 0.5, 1.0, 0.0)
	
    
	var _value = (_to - _from) * 0.5;
	return _from + _value + sin((((get_timer()/1000000 * 0.001) + _duration * _offsset) / _duration) * (pi*2)) * _value;
}