state = 0;
t = 0;
ysp = 0;
ground = instance_create(x, y, oCliff);
ground.image_xscale = 5;
ground.visible = false;

for (var i = 0; i < 5; i++)
{
    ydraw[i] = true;
    yoff[i] = 0;
}

depth = 90;
