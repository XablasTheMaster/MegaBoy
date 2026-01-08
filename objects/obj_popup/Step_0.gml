y += vel_y;

alpha = lerp(alpha, 0, .1)

if(alpha <= .1) instance_destroy();