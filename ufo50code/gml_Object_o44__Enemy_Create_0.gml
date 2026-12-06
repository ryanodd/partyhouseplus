active = true;
image_speed = 0.2;
speed = 1;
flicker = 0;
slowCount = 0;
flammable = 0;
checkDist = 16;

if (instance_place(x + checkDist, y, o44_Path))
    direction = 0;
else if (instance_place(x, y - checkDist, o44_Path))
    direction = 90;
else if (instance_place(x - checkDist, y, o44_Path))
    direction = 180;
else
    direction = 270;

maxHP = 50;
hp = maxHP;
armor = 0;
damage = 1;
origSpeed = 1;
flying = false;
follow = false;
followTimer = 480;
activeCave = -4;
value = 1;
