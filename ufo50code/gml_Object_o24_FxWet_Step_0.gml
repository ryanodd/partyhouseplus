ysp += 0.05;
xx += xsp;
yy += ysp;
x = floor(xx);
y = floor(yy);

if (t-- <= 0)
    instance_destroy();
