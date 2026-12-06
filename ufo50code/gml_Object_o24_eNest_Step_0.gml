if (!init)
{
    if (place_meeting(x + 16, y, oBlockPar))
        face = -1;
    
    visible = true;
    init = true;
}

if (t-- <= 0)
{
    t = scrChoose(210, 300);
    
    if (scrOnScreenEx(16) && instance_number(o24_eBug) < 8)
    {
        activeState = STATE_ACTIVE;
        
        repeat (scrChoose(1, 2, 2, 3, 3))
        {
            var b = instance_create(x, y, o24_eBug);
            b.ysp = scrRandomRange(-1, 1);
            
            if (face == 1)
                b.xsp = scrRandomRange(0.5, 1);
            else
                b.xsp = scrRandomRange(-0.5, -1);
            
            b.visible = true;
        }
    }
    else
    {
        t = 60;
    }
}
