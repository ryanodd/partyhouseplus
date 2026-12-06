if (scrOnScreenEx(0))
{
    if (!photoed)
    {
        var bDir = scrIRandomRange(-2, 2) * 5;
        
        for (i = 0; i < 3; i++)
        {
            var bbDir = 180 + bDir + (20 * (i - 1));
            var bean = instance_create(x + lengthdir_x(10, bbDir), y + lengthdir_y(10, bbDir), o46_eAsteroid);
            bean.direction = bbDir;
            bean.state = 1;
            bean.speed = scrRandomRange(1, 1.5);
        }
    }
}
