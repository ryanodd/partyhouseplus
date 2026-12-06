image_speed = 0;
state = 0;
t = 0;
step = 0;
spd = 30;
dir = 0;
face = 1;
fin = false;
diag = false;
num = 0;
img = 0;
timg = 0;
ii = 0;
var ofire = instance_place(x, y, o16_Firetrail);

if (ofire)
{
    with (ofire)
        instance_destroy();
}
