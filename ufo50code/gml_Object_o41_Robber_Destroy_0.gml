if (verify(obj))
{
    if (obj.on)
    {
        if (!pickedUp)
        {
            var drop = scr41_ObjectThrow(obj, x + obj.shiftX, (y + obj.shiftY) - 8, 0, 0, faceDirection);
            
            with (drop)
            {
                x = scrQuantize(x, 8);
                aX = x;
                owner = id;
            }
            
            scrJPlat_ObjectExitWall(drop, true);
        }
    }
}

with (obj)
    instance_destroy();

sprite_delete(mask);
