if(room==rm_menu) return;
if(room==rm_credits) return;

if(timer_seta > 0) draw_sprite(spr_seta, floor(seta_frame), (screen_w_half*2) - 70, screen_h_half);