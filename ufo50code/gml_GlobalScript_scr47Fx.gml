function scr47Fx(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8, arg9, arg10)
{
    var myFx = instance_create(arg0, arg1, oFxDummy);
    
    with (myFx)
    {
        sprite_index = arg2;
        image_speed = arg3;
        image_xscale = arg4;
        image_yscale = arg5;
        image_angle = arg6;
        direction = arg7;
        speed = arg8;
        friction = arg9;
        depth = arg10;
    }
}
