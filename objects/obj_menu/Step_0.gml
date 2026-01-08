if(room == rm_gameOver) return;
if(room == rm_credits) return;


var _esc = keyboard_check_pressed(vk_escape)

if(gamepad_button_check_pressed(0,gp_start) || _esc){
	menu=!menu;
	global.paused = !global.paused;
}