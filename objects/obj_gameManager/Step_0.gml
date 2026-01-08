if(room==rm_menu) return;
if(room==rm_credits) return;
var _seq = 0;
//seta_frame += seta_speed * seta_dir;
timer_seta--;
if(room == rm_gameOver || room==rm_end){
	if(gamepad_button_check_pressed(0,gp_start) && !instance_exists(obj_diamond)){
		global.score = 0;
		with(instance_create_layer(0,0,"transicao", obj_diamond)){
			xpos = -16;
			ypos = 146;
			roomGoto = rm_lvl1;
		}	
	}
}else{
	if(gamepad_button_check_pressed(0, gp_select)) game_end();	


}

//if(seta_frame >= sprite_get_number(spr_seta) - 1){
//	seta_frame = sprite_get_number(spr_seta) - 1;
//	seta_dir = -1
//}else if(seta_frame <= 0){
//	seta_frame = 0;
//	seta_dir = 1;
//}