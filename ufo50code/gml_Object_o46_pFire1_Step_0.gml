event_inherited();

if (hit)
    exit;

var wall = instance_place(x, y, oBlockPar);

if (verify(wall))
{
    x = wall.x;
    var spark = instance_create(x, y, o46_FxSpark);
    spark.direction = 180 + scrIRandomRange(-30, 30);
    spark.speed = 3;
    instance_destroy();
    exit;
}

x += 8;

if (!scrOnScreenEx(0))
{
    instance_destroy();
    exit;
}

if (t++ >= 32)
{
    instance_destroy();
    exit;
}
