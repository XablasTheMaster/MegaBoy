if(global.paused){
	image_speed=0;
	return;
}else{
	image_speed=1;	
}
if(obj_gameManager.player_chegando) return;
var chao = place_meeting(x,y+1,obj_block);
var _left = keyboard_check(vk_left);
var _right = keyboard_check(vk_right);
var _jmp = keyboard_check(ord("X"));
var _shoot = keyboard_check(ord("Z"))
imune_time--;
shoot_time--;

if(_left || _right || _jmp)
{
	controller = 0;
}

if(abs(gamepad_axis_value(0, gp_axislh)) > 0.2)
{
	_left = abs(min(gamepad_axis_value(0, gp_axislh), 0));	
	_right = max(gamepad_axis_value(0, gp_axislh), 0);	
	controller = 1;
}

if(gamepad_button_check(0,gp_face1)){
	_jmp=1;
	controller=1	
}

velh = (_right - _left) * spd;

if(chao)
{
	coyote_time = coyote_timer;
	if(_jmp)
	{
		velv = jmp_force;	
	}
}else{
	velv += grv;	
	coyote_time--;
}

if(_jmp && coyote_time > 0)
{
	velv = jmp_force;	
}

if(instance_exists(obj_diamond))
{
	velh = 0;
	velv = 0;
}

if((_shoot || gamepad_button_check(0, gp_shoulderrb)) && shoot_time <= 0)
{
	var _dir = 0
	shoot_time = shoot_timer;
	if(image_xscale > 0) _dir = 0 else if(image_xscale < 0) _dir = 180;
	with(instance_create_layer(x+image_xscale * 10, y, "bullets", obj_shoot))
	{
		direction = _dir;
		speed = 10
	}
}


if(!chao)
{
	sprite_index = spr_player_jumping
}else{
	if(velh != 0)
	{
		sprite_index = spr_player_running;
	}else{
		sprite_index = spr_player_idle;	
		if(_shoot || gamepad_button_check(0, gp_shoulderrb)) sprite_index = spr_player_shoot;
	}
}