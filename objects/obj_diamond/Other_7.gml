room_goto(roomGoto)
if(instance_exists(obj_player)) instance_destroy(obj_player)

if(player) instance_create_layer(xpos,ypos,"player",obj_player)
obj_gameManager.player_chegando = true;
obj_gameManager.timer_seta=game_get_speed(gamespeed_fps) * 3;
obj_camera.follow = obj_player;


image_speed=-1;