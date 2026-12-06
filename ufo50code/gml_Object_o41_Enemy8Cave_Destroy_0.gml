if (verify(obj))
{
    if (obj.on)
    {
        var drop = scr41_ObjectThrow(obj, scrQuantize(x + obj.shiftX, 8), y + obj.shiftY, 0, 0, faceDirection);
        
        if (verify(drop))
        {
            drop.owner = id;
            scrJPlat_ObjectExitWall(drop, true);
        }
        
        scr41_ObjectClear(obj);
        
        if (pickedUp && verify(o41_Mini))
            drop.owner = o41_Mini.id;
    }
}

with (obj)
    instance_destroy();
