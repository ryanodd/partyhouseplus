function scr13_ThrowObject()
{
    var projectile = instance_create(x - 8, y - 40, o13__Thrown);
    
    if (inCrouch)
        projectile.y += 16;
    
    scr13_ObjectCopy(id, projectile);
    projectile.thrower = id;
    projectile.objFaceDirection = faceDirection;
    scrJPlat_ObjectExitWall(projectile, 1);
    
    if (!holdUp && !holdDown)
    {
        if (!projectile.objWeakThrow)
            scrJPlat_Accelerate(projectile, 4.5, 0, faceDirection, 0);
        else
            scrJPlat_Accelerate(projectile, 2, 0, faceDirection, 0);
    }
    else if (holdUp)
    {
        if (!projectile.objWeakThrow)
            scrJPlat_Accelerate(projectile, 2, -5, faceDirection, 0);
        else
            scrJPlat_Accelerate(projectile, 1, -3.5, faceDirection, 0);
    }
    else if (holdDown)
    {
        if (!projectile.objWeakThrow)
            scrJPlat_Accelerate(projectile, 4.5, 2, faceDirection, 0);
        else
            scrJPlat_Accelerate(projectile, 2, 1, faceDirection, 0);
    }
    
    scr13_ObjectClear();
}
