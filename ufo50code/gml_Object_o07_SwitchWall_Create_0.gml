depth = 100001;
myScreen = -1;
active = true;
image_speed = 0.5;
alarm[1] = 10;
alarm[0] = 20 + scrIRandom(20);

if (place_meeting(x, y, obj_floor))
    depth = 1000002;

doSmoke = true;
