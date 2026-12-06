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
        else
        {
            event_user(0);
            
            with (throwObj)
            {
                if (verify(o41_Mini))
                    owner = o41_Mini.id;
            }
        }
    }
}

with (obj)
    instance_destroy();
