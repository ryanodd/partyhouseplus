function scr41_ObjectThrow(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var sourceObj = arg0;
    var xPos = arg1;
    var yPos = arg2;
    var xVel = arg3;
    var yVel = arg4;
    var faceDir = arg5;
    var proj = instance_create(xPos, yPos, o41__Thrown);
    
    if (verify(proj) && verify(sourceObj))
    {
        scr41_ObjectCopy(sourceObj, proj);
        
        if (sourceObj.asymmetrical)
            proj.faceDirection = faceDir;
        else
            proj.faceDirection = RIGHT;
        
        if (proj.willReturn)
            proj.returnTimer = 15;
        
        proj.deltaX = xVel;
        proj.deltaY = yVel;
        
        if (proj.straightThrow && xVel != 0)
        {
            proj.gravityOn = false;
            proj.deltaY = 0;
        }
        
        if (proj.heavy)
        {
            proj.deltaX /= 2;
            proj.deltaY /= 2;
        }
        
        return proj;
    }
    else
    {
        return -4;
    }
}
