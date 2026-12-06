if (instance_exists(oPlayer))
{
    xP = oPlayer.x;
    yP = oPlayer.y;
}

if (sineM == 1)
{
    if (ySine < 12)
    {
        ySine += 0.2;
    }
    else
    {
        ySine = 12;
        sineM = -1;
    }
}
else if (ySine > -12)
{
    ySine -= 0.2;
}
else
{
    ySine = -12;
    sineM = 1;
}

if (knockSpd < 0.5)
{
    if (x < xP)
    {
        if (xsp < xspMax)
            xsp += 0.02;
    }
    else if (x > xP)
    {
        if (xsp > -xspMax)
            xsp -= 0.02;
    }
    
    x += (xsp * xBrake);
    yAim = max(camera_get_view_y(view_get_camera(0)) + 16, yP - 64) + ySine;
    
    if (y < (yAim - 0.5))
        y += 0.5;
    else if (y > (yAim + 0.5))
        y -= 0.5;
}

if (knockSpd > 0)
{
    x += lengthdir_x(knockSpd, knockDir);
    y += lengthdir_y(knockSpd, knockDir);
    knockSpd *= 0.9;
    
    if (knockSpd < 0.1)
        knockSpd = 0;
}

if (stateA == 0)
{
    if (shot)
    {
        if (verify(b))
            b.x = x;
    }
    
    if (xBrake < 1)
    {
        xBrake += 0.025;
    }
    else
    {
        xBrake = 1;
        
        if (shot)
        {
            shot = false;
            
            with (b)
                instance_destroy();
            
            image_speed = 0;
            image_index = 0;
        }
    }
    
    if (tAtt++ >= 180)
    {
        tAtt = 0;
        image_speed = 0.16666666666666666;
        stateA = 1;
    }
}
else if (stateA == 1)
{
    if (xBrake > 0)
        xBrake -= 0.05;
    else
        xBrake = 0;
    
    if (tAtt++ >= 30)
    {
        tAtt = 0;
        
        if (y > camera_get_view_y(view_get_camera(0)))
        {
            with (o24_Mas)
                scrSfx(soundCloudShot, 83);
            
            shot = true;
            var yLig = ceil(y / 16) * 16;
            var numLig = 0;
            var safety = 0;
            
            while (!collision_rectangle(x - 4, (yLig + (16 * numLig)) - 4, x + 4, yLig + (16 * numLig) + 4, oBlockPar, 0, 0))
            {
                numLig++;
                
                if ((yLig + (16 * numLig)) > (camera_get_view_y(view_get_camera(0)) + 216))
                    break;
                
                if (safety++ >= 24)
                    break;
            }
            
            b = instance_create(x, yLig, o24_Lightning);
            b.image_yscale = numLig;
        }
        
        stateA = 0;
    }
}
