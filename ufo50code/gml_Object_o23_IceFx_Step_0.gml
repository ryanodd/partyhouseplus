t++;

if (t == 8)
    image_index = 1;
else if (t == 20)
    image_index = 2;
else if (t >= 70)
    instance_destroy();

ysp *= 0.97;
yy += ysp;
y = ceil(yy);
