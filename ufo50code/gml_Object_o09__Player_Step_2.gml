if (instance_exists(grabbee))
{
    if (!instance_exists(grabbee.grabber))
    {
        grabbee = -4;
        grabbing = false;
        exit;
    }
    
    with (grabbee)
    {
        if (grabber.animStart == 11)
        {
            scr09_SetAnim(UnknownEnum.Value_18, 14, 14, -1);
            
            if (grabber.faceLeft)
                x = grabber.x - 24;
            else
                x = grabber.x + 24;
            
            y = grabber.y + 1;
        }
        else
        {
            if (animState != UnknownEnum.Value_13)
                scr09_SetAnim(UnknownEnum.Value_18, 16, 16, -1);
            
            if (grabber.animState == UnknownEnum.Value_12)
            {
                scr09_SetAnim(UnknownEnum.Value_15, 17, 17, -1);
                
                if (grabber.faceLeft)
                {
                    x = grabber.x + 20;
                    faceLeft = false;
                }
                else
                {
                    x = grabber.x - 20;
                    faceLeft = true;
                }
                
                y = grabber.y + 1;
                z = grabber.z + 12;
                depth = grabber.depth + 1;
            }
            else
            {
                if (grabber.faceLeft)
                    x = grabber.x - 16;
                else
                    x = grabber.x + 16;
                
                y = grabber.y + 1;
                depth = grabber.depth + 1;
            }
            
            if (grabber.z > 0)
            {
                z = grabber.z;
                image_yscale = -1;
                
                if (grabber.pileCharge == -2)
                {
                    if (grabber.animFrame == 0)
                    {
                        if (grabber.faceLeft)
                            x = grabber.x - 16;
                        else
                            x = grabber.x + 16;
                        
                        depth = grabber.depth - 1;
                    }
                    else if (grabber.animFrame == 1)
                    {
                        x = grabber.x;
                        depth = grabber.depth + 1;
                    }
                    else if (grabber.animFrame == 2)
                    {
                        if (!grabber.faceLeft)
                            x = grabber.x - 16;
                        else
                            x = grabber.x + 16;
                        
                        depth = grabber.depth - 1;
                    }
                    else if (grabber.animFrame == 3)
                    {
                        x = grabber.x;
                        depth = grabber.depth - 1;
                    }
                }
            }
        }
    }
}

if (!instance_exists(o09__Game))
    exit;

if (player == 0)
{
    o09__Game.p1_hp = hp;
    o09__Game.p1_cash = cash;
    o09__Game.p1_visible = visible;
}
else
{
    o09__Game.p2_hp = hp;
    o09__Game.p2_cash = cash;
    o09__Game.p2_visible = visible;
}

depth = room_height - y;

if (o09__Game.state == -1 && animState != UnknownEnum.Value_15 && !visible)
    zeroSpeed();

hsf += hspd;
vsf += vspd;
var h = hsf & -1;
var v = vsf & -1;
x += h;
y += v;
hsf -= h;
vsf -= v;
event_user(EVENT_BOUNDARY_CLAMP);

enum UnknownEnum
{
    Value_12 = 12,
    Value_13,
    Value_15 = 15,
    Value_18 = 18
}
