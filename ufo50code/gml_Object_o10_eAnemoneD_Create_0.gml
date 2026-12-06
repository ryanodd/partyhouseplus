event_inherited();
type = 4;
hpMax = 8;
hp = hpMax;
shotCountMax = 120;
shotCount = shotCountMax;
createBubbles = false;
doesBump = false;
doesStun = false;
x = ((x div 16) * 16) + 8;
y = ((y div 16) * 16) + 8;
init = false;
image_speed = 0.05;
depth = 200;

if (scrIRandom(10) == 0)
{
    var e = instance_create(x, y, o10_eClownFish);
    e.depth = depth + 1;
}
