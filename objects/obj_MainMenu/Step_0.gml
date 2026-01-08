var _up = keyboard_check_pressed(vk_up);
var _down = keyboard_check_pressed(vk_down);

if(gamepad_button_check_pressed(0, gp_padu)) _up=true;
if(gamepad_button_check_pressed(0, gp_padd)) _down=true;

if(gamepad_button_check_released(0, gp_padu)) _up=false;
if(gamepad_button_check_released(0, gp_padd)) _down=false;

if(_up){
	index--;	
}

if(_down){
	index++;	
}
if(index > array_length(option)-1)
{
	index=0;	
}else if(index < 0)
{
	index=array_length(option)-1;
}

if(gamepad_button_check_pressed(0, gp_face1) || keyboard_check_pressed(ord("X")))
{
	switch(index){
		case 0:
			with(instance_create_layer(0,0,"transicao", obj_diamond))
			{
				xpos = -16;
				ypos = 146;
				roomGoto = rm_lvl1;
			}
			break;
		case 1:
			with(instance_create_layer(0,0,"transicao", obj_diamond))
			{
				player=false;
				xpos = -16;
				ypos = 146;
				roomGoto = rm_credits;
			}
			break;
		case 2:
			game_end();
			break;
	}
}