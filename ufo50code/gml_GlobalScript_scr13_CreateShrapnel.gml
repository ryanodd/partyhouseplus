function scr13_CreateShrapnel(arg0, arg1, arg2, arg3)
{
    if (!verify(o13_Game))
        return false;
    
    var shrapnel = instance_create(arg0 - 4, arg1 - 4, o13_Shrapnel);
    shrapnel.image_index = arg2;
    scrJPlat_Accelerate(shrapnel, -2, -4, 1, 0);
    
    if (onTracks)
        shrapnel.deltaX -= o13_Game.trainSpeed;
    
    if (arg3 == 1)
        return true;
    
    shrapnel = instance_create(arg0 + 4, arg1 - 4, o13_Shrapnel);
    shrapnel.image_index = arg2;
    scrJPlat_Accelerate(shrapnel, 2, -4, 1, 0);
    
    if (onTracks)
        shrapnel.deltaX -= o13_Game.trainSpeed;
    
    if (arg3 == 2)
        return true;
    
    shrapnel = instance_create(arg0 - 4, arg1 + 4, o13_Shrapnel);
    shrapnel.image_index = arg2;
    scrJPlat_Accelerate(shrapnel, -3, -3, 1, 0);
    
    if (onTracks)
        shrapnel.deltaX -= o13_Game.trainSpeed;
    
    if (arg3 == 3)
        return true;
    
    shrapnel = instance_create(arg0 + 4, arg1 + 4, o13_Shrapnel);
    shrapnel.image_index = arg2;
    scrJPlat_Accelerate(shrapnel, 3, -3, 1, 0);
    
    if (onTracks)
        shrapnel.deltaX -= o13_Game.trainSpeed;
    
    if (arg3 == 4)
        return true;
}
