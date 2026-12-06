event_inherited();
life = -1;
damageValue = 0;
dAnim = 19;
deletable = true;
image_index = scrIRandomRange(0, 3);
image_speed = 1/3;
t = scrChoose(10, 20, 30);
tInit = 0;

if (scrIRandomRange(0, 1) == 0)
{
    sin1 = 90;
    sin2 = 270;
}
else
{
    sin1 = 270;
    sin2 = 90;
}

active = true;
