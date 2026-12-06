active = true;

for (var i = 0; i < capacity; i++)
{
    if (scrIRandom(1))
        continue;
    
    if (mode == MODE_HORIZONTAL)
    {
        var _x = x + 16 + (16 * i);
        var _y = y + 8;
        spawned[spawnCount] = instance_create(_x, _y, o32_eParked);
        
        with (spawned[spawnCount])
        {
            sprite_index = s32_eCarV;
            image_index = scrIRandom(11);
            image_speed = 0;
        }
        
        spawnCount++;
    }
    else if (mode == MODE_VERTICAL)
    {
        var _x = x + 16;
        var _y = y + 16 + (16 * i);
        spawned[spawnCount] = instance_create(_x, _y, o32_eParked);
        
        with (spawned[spawnCount])
        {
            sprite_index = s32_eCarH;
            image_index = scrIRandom(5);
            image_speed = 0;
            image_xscale = scrChoose(-1, 1);
        }
        
        spawnCount++;
    }
    else
    {
    }
}
