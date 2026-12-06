if (scrOnScreenEx(0))
{
    if (!photoed)
    {
        if (!shot)
        {
            var bul = instance_create(x, y + 8, o46_eBullet9);
            bul.direction = 200;
            bul.speed = 1;
        }
    }
}
