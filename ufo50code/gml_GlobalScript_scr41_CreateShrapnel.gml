function scr41_CreateShrapnel(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var shrap = instance_create(arg2, arg3, o41_Shrapnel);
    
    if (verify(shrap))
    {
        shrap.sprite_index = arg0;
        shrap.image_index = arg1;
        shrap.image_speed = 0;
        scrJPlat_Accelerate(shrap, arg4, arg5, 1, 0);
    }
    
    return shrap;
}
