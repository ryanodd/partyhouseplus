if (fireCount > 0)
{
    fireCount -= 1;
}
else
{
    var obj = instance_nearest(x, y, o01__Enemy);
    
    if (instance_exists(obj))
    {
        if (distance_to_point(obj.x, obj.y) < 96)
        {
            if (scrOnScreenEx(0))
                scrSfx(sfx_shot04, 5, false, false);
            
            scrCreateBullet(o01_ShotTurret, x + 8, y + 8, -1, obj.x, obj.y, 4);
            fireCount = fireCountMax;
        }
    }
}
