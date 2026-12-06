animFrame += 1;

if (state >= 100)
{
    var attackOffY = 8;
    
    if (animState == UnknownEnum.Value_4 || animState == UnknownEnum.Value_5 || animState == UnknownEnum.Value_6)
    {
        if (animFrame == 1)
        {
            if (faceLeft)
                obj = instance_create(x - 16, y - attackOffY, o09_PlayerHit);
            else
                obj = instance_create(x + 16, y - attackOffY, o09_PlayerHit);
            
            obj.ownerID = id;
            obj.faceLeft = faceLeft;
            
            if (animState == UnknownEnum.Value_6)
                obj.knockdown = true;
        }
    }
}

if ((animStart + animFrame) > animEnd)
{
    animFrame = 0;
    
    if (animSpeed > 0)
    {
        if (animState == UnknownEnum.Value_4)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
            
            if (hitConfirm)
                combo += 1;
        }
        else if (animState == UnknownEnum.Value_5)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
            
            if (hitConfirm)
                combo += 1;
        }
        else if (animState == UnknownEnum.Value_6)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
            
            if (hitConfirm)
                combo += 1;
        }
        else if (animState == UnknownEnum.Value_13)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
        }
        else if (animState == UnknownEnum.Value_12)
        {
            scr09_SetAnim(UnknownEnum.Value_0, 0, 0, -1);
        }
    }
}

alarm[0] = animSpeed;

enum UnknownEnum
{
    Value_0,
    Value_4 = 4,
    Value_5,
    Value_6,
    Value_12 = 12,
    Value_13
}
