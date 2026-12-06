if (state == 0)
{
    with (o46_eSiner)
        sprite_index = s46_eBird;
    
    state = 1;
}
else if (state == 1)
{
    if (camera_get_view_x(view_get_camera(0)) >= 160)
    {
        t = 0;
        pluron = instance_create(camera_get_view_x(view_get_camera(0)) - 16, camera_get_view_y(view_get_camera(0)) + 80, o46_Pluron);
        port = dImg[stepText];
        state = 2;
    }
}
else if (state == 2)
{
    for (var i = 0; i < 3; i++)
    {
        strText[i] = "";
        sizText[i] = string_length(dText[i][stepText]);
    }
    
    lineText = 0;
    state = 3;
}
else if (state == 3)
{
    t++;
    
    if (lineText < 3)
    {
        if ((t % 3) == 0)
        {
            strText[lineText] = string_copy(dText[lineText][stepText], 0, charText);
            charText++;
            
            if (charText > sizText[lineText])
            {
                charText = 0;
                lineText++;
            }
        }
    }
    
    if (stepText < 7)
    {
        if (t >= 660)
        {
            t = 0;
            stepText++;
            port = dImg[stepText];
            state = 2;
        }
    }
    
    if (camera_get_view_x(view_get_camera(0)) >= 2528)
    {
        if (verify(oPlayer))
        {
            xP1 = oPlayer.x;
            yP1 = round(oPlayer.y);
            
            with (oPlayer)
                instance_destroy();
        }
        
        if (verify(o46_Pluron))
        {
            xP2 = o46_Pluron.x;
            yP2 = round(o46_Pluron.y);
            
            with (o46_Pluron)
                instance_destroy();
        }
        
        with (o46_Mas)
        {
            drawHUD = false;
            state = 11;
        }
        
        state = 10;
    }
}
else if (state == 10)
{
    xsp += 0.05;
    xP1 += xsp;
    xP2 += xsp;
    
    if (xP1 > (camera_get_view_x(view_get_camera(0)) + 384 + 64) && xP2 > (camera_get_view_x(view_get_camera(0)) + 384 + 64))
        state = 11;
}
else if (state == 11)
{
    scrGetInput(0);
    
    if (fire2pressed)
    {
        muteBGM();
        
        with (o46_Mas)
            camMode = 0;
        
        var levend = instance_create(x, y, o46_LevelEnd);
        levend.state = 1;
        state = 12;
    }
}

if (state >= 2)
{
    if (tPort++ >= 10)
    {
        tPort = 0;
        
        if (imgPort == 0)
            imgPort = 1;
        else
            imgPort = 0;
    }
}
