function scr29_Shrapnel(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    var shrapSprite = arg0;
    var originX = arg1;
    var originY = arg2;
    var dX1 = arg3;
    var dY1 = arg4;
    var dX2 = arg5;
    var dY2 = arg6;
    var shrap = instance_create(originX, originY, o29_Shrapnel);
    
    with (shrap)
        sprite_index = shrapSprite;
    
    scrJPlat_Accelerate(shrap, -dX1, dY1, 1, 0);
    shrap = instance_create(originX, originY, o29_Shrapnel);
    
    with (shrap)
        sprite_index = shrapSprite;
    
    scrJPlat_Accelerate(shrap, dX1, dY1, 1, 0);
    shrap = instance_create(originX, originY, o29_Shrapnel);
    
    with (shrap)
        sprite_index = shrapSprite;
    
    scrJPlat_Accelerate(shrap, -dX2, dY2, 1, 0);
    shrap = instance_create(originX, originY, o29_Shrapnel);
    
    with (shrap)
        sprite_index = shrapSprite;
    
    scrJPlat_Accelerate(shrap, dX2, dY2, 1, 0);
    return true;
}
