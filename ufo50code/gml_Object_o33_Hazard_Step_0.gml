var centerY = y + 8;
depth = 1500 - centerY;

if (instance_place(x, y, o33___Wall))
    instance_destroy();

if (instance_place(x, y, o33__CircleObstacle))
    instance_destroy();

if (instance_place(x, y, o33_Water))
    instance_destroy();
