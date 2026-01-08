shoot_timer = delay;
shoot_time = 0;

points=100;


dmg_shoot=1;
dmg_contact=1;
hp=1;


flash = 0;

dir = 0;

if(image_angle == 180) dir = 0;
if(image_angle == 0) dir = 180;
if(image_angle == -90) dir = 90;
if(image_angle == 90) dir = -90;