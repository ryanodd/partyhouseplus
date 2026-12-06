if (!operational)
    exit;

if (!init)
{
    if (global.g16_lvClear[global.g16_lvCurr] == UnknownEnum.Value_0)
    {
        var xScreen = scrQuantize(x, 384, 1);
        var yScreen = scrQuantize(y, 224, 1);
        var myCapsule = -4;
        
        if (global.g16_lvCurr == 25 && global.g16_xCP != -1)
        {
            with (o16_CapsulePad)
            {
                if (dest != -1)
                    continue;
                
                if (point_in_rectangle(x, y, xScreen, yScreen, (xScreen + 384) - 1, (yScreen + 224) - 1))
                {
                    myCapsule = id;
                    break;
                }
            }
        }
        else
        {
            with (o16_CapsulePad)
            {
                if (dest == -1)
                    continue;
                
                if (point_in_rectangle(x, y, xScreen, yScreen, (xScreen + 384) - 1, (yScreen + 224) - 1))
                {
                    myCapsule = id;
                    break;
                }
            }
        }
        
        if (instance_exists(myCapsule))
        {
            with (myCapsule)
                state = STATE_INACTIVE;
            
            myLock = instance_create(myCapsule.x, myCapsule.y - 16, oBlockSq);
            myLock.sprite_index = s16_ParasiteLock;
            myLock.visible = true;
        }
    }
    else
    {
        image_index = 2;
        state = 1;
    }
    
    visible = true;
    init = true;
}

if (state == 0)
{
    if (t++ >= 10)
    {
        t = 0;
        
        if (image_index == 0)
            image_index = 1;
        else
            image_index = 0;
    }
}

enum UnknownEnum
{
    Value_0
}
