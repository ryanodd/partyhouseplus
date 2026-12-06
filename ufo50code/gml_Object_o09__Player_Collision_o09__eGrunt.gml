if (holdLeft || holdRight)
{
    if (!grabbing && !hasWeapon && !carrying && animState == UnknownEnum.Value_2 && other.type != 12 && other.animState == UnknownEnum.Value_14 && other.stunCount > 0 && other.z == 0 && other.walkSpeed > 0 && scr09_CheckYAxis(y, other.y))
    {
        dashCount = 0;
        scr09_SetAnim(UnknownEnum.Value_11, 11, 11, 20);
        grabbing = true;
        grabbee = other.id;
        grabCount = 120 + (60 * myThrow);
        speed = 0;
        other.grabbed = true;
        other.grabber = id;
        other.stunCount = 0;
        
        if (faceLeft)
            other.faceLeft = false;
        else
            other.faceLeft = true;
    }
}

enum UnknownEnum
{
    Value_2 = 2,
    Value_11 = 11,
    Value_14 = 14
}
