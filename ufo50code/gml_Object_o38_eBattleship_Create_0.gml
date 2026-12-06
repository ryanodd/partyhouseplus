event_inherited();
life = 50;
coinValue = 10;
dAnim = 16;
image_speed = 0.1;
xsp = 0.2;
ysp = 0.2;
spdMax = 0.2;
acc = 0.001;
dir = scrIRandom(35) * 10;
xAim = x + lengthdir_x(16, dir);
yAim = y + lengthdir_y(16, dir);
rot = scrChoose(45, 135, 225, 315);
step = 0;
tt = 0;

for (var i = 0; i < 3; i++)
{
    var _x = round(x + lengthdir_x(64, rot + (180 * i)));
    var _y = round(y + lengthdir_y(64, rot + (180 * i)));
    orb[i] = instance_create(_x, _y, o38_Buzzorb);
}

tDeath = 0;
stateDeath = 0;
