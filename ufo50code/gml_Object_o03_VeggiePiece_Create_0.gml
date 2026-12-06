depth = 10;
dflash = 20;
gravity = 0.05;
direction = scrRandomRange(100, 135);

if (verify(o03_Ufo))
{
    if (o03_Ufo.tdir == 1)
        direction = scrRandomRange(45, 80);
}

speed = 1;
maxspeed = 1.5;
image_speed = 0;
image_index = 1;
