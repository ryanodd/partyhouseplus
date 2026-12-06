function scr42_FX(arg0, arg1, arg2, arg3)
{
    var newFX = instance_create(arg2, arg3, o42__FX);
    
    with (newFX)
    {
        sprite_index = arg0;
        imageSpeed = arg1;
        depth = 5;
    }
    
    return newFX;
}
