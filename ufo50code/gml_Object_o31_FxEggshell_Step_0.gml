ysp += 0.2;
xx += face;
yy += ysp;
x = floor(xx);
y = floor(yy);

if (t++ >= 20)
    instance_destroy();
