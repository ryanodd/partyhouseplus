function scr41_ObjectExplode(arg0)
{
    with (arg0)
    {
        var shrap = scr41_CreateShrapnel(sprite_index, image_index, x, y, -3, -3);
        
        with (shrap)
            poisoned = other.poisoned;
        
        shrap = scr41_CreateShrapnel(sprite_index, image_index, x, y, 3, -3);
        
        with (shrap)
            poisoned = other.poisoned;
        
        shrap = scr41_CreateShrapnel(sprite_index, image_index, x, y, -2, -4);
        
        with (shrap)
            poisoned = other.poisoned;
        
        shrap = scr41_CreateShrapnel(sprite_index, image_index, x, y, 2, -4);
        
        with (shrap)
            poisoned = other.poisoned;
    }
}
