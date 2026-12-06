depth = 50;
origX = x;
origY = y;
image_speed = 0.5;
vspeedMax = 10;
resetTimerMax = 360;
resetTimer = 0;
player = -4;
faceLeft = false;
on_ground = false;
combo = 0;
comboMeter = 0;

if (!instance_exists(o26_SoccerCol))
    instance_create(x, y, o26_SoccerCol);
