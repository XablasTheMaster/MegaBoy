if(global.paused) return;

if(obj_gameManager.player_chegando) return;


repeat(abs(velh)) {
    var dir = sign(velh);

    // Se tem parede na frente
    if (place_meeting(x + dir, y, obj_block)) {
        velh = -velh; // inverte
        break;
    }

    // Se não tem chão na frente
	if(!place_meeting(x+(dir * sprite_width * .5),y+1,obj_block))
	{
		velh = -velh;
		break;
	}

    // Se não bateu nem tá na borda → anda
    x += dir;
}
