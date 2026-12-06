if (scrOnScreenEx(0) && !photoed)
{
    for (var i = -1; i < 2; i += 2)
    {
        var dir = 90 + (30 * i);
        var mini = instance_create(x + lengthdir_x(6, dir), y + lengthdir_y(6, dir), o46_eChopperMini);
        mini.direction = dir;
        mini.speed = 2;
        mini.state = 0;
    }
}
