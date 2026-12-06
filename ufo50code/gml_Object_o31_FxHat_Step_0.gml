t++;

if ((t % 20) == 0)
    rot = scrWrap(rot - 90, 360);

ysp += 0.01;
x += xsp;
y += ysp;

if (t >= 120)
    instance_destroy();
