function scr41_FireProjectile(arg0, arg1, arg2, arg3, arg4)
{
    var proj = instance_create(arg1, arg2, arg0);
    
    if (verify(proj))
    {
        if (proj.appearSprite != -4)
            scrFX(proj.appearSprite, proj.appearImageSpeed, proj.x + proj.appearXShift, proj.y + proj.appearYShift);
        
        proj.deltaX = arg3;
        proj.deltaY = arg4;
        proj.owner = id;
        
        if (proj.deltaX < 0)
            proj.faceDirection = -1;
        else
            proj.faceDirection = 1;
    }
    
    return proj;
}
