stepped = false;
life = 10;
footCount = 0;
shotTrig = 0;
obj = instance_place(x, y, o15_Bat);

if (instance_exists(obj))
{
    with (obj)
        instance_destroy();
}

dFlash = false;
drawShadow = false;
xShadowCheck = 0;
yShadowCheck = 16;
sndCrush[0] = sfx_crush00a;
sndCrush[1] = sfx_crush00b;
sndCrush[2] = sfx_crush00c;
sndCrack[0] = sfx_crack01a;
sndCrack[1] = sfx_crack01b;
sndCrack[2] = sfx_crack01c;
sndCrack[3] = sfx_crack01d;
sndCrack[4] = sfx_crack01e;
image_speed = 0.2;
depth = 500;
visible = false;

if (global.attractMode)
    visible = true;
