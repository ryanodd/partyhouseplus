if (!active)
    exit;

if (t++ >= 20)
{
    t = 0;
    var obj = instance_create((x + 8 + rand(0, 8)) - rand(0, 8), (y + 8 + rand(0, 8)) - rand(0, 8), oFX_StarRotate);
    obj.direction = 90;
    obj.image_speed = 0.5;
    obj.speed = rand(1, 3) / 2;
    obj.depth = depth - 16;
}
