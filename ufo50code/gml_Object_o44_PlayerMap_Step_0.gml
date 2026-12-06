if (!instance_exists(o44__Game))
    exit;

if (!verify(oGame))
    exit;

if (!init)
{
    var node = instance_place(x, y, o44_MapNode);
    
    if (node)
    {
        prevNode = node;
        o44__Game.currLevel = node.level;
        init = true;
    }
    else
    {
        exit;
    }
}

if (!wake)
{
    if (t++ >= 60)
    {
        wake = true;
        
        with (o44_MapNode)
            visible = true;
    }
    else
    {
        exit;
    }
}

if (!moving)
{
    scrGetInput(0);
    var onWonNode = false;
    var obj = instance_place(x, y, o44_MapNode);
    
    if (verify(obj))
    {
        if (obj.winState > 0)
            onWonNode = true;
    }
    
    if (fire2pressed)
    {
        if (o44__Game.currLevel > -1 && !oGame.fadeIn && !oGame.fadeOut)
        {
            muteBGM();
            scrSfx(sfx_select02, 20);
            global.g44_xMap = x;
            global.g44_yMap = y;
            
            with (o44_MapNode)
                visible = false;
            
            o44__Game.state = -2;
            oGame.fadeOut = true;
            instance_destroy();
            exit;
        }
    }
    else if (pressUp)
    {
        obj = -4;
        
        for (var i = 1; i < 10; i++)
        {
            obj = instance_position(x, y - (16 * i), o44_MapNode);
            
            if (verify(obj))
                break;
        }
        
        if (verify(obj))
        {
            if (onWonNode || obj.winState == 1 || obj.winState == 2)
            {
                xFace = 1;
                deltaY = -1;
                sprite_index = s44_CaveGirlU;
                image_index = 1;
                image_speed = 0.2;
                moving = true;
            }
        }
    }
    else if (pressDown)
    {
        obj = -4;
        
        for (var i = 1; i < 10; i++)
        {
            obj = instance_position(x, y + (16 * i), o44_MapNode);
            
            if (verify(obj))
                break;
        }
        
        if (verify(obj))
        {
            if (onWonNode || obj.winState == 1 || obj.winState == 2)
            {
                xFace = 1;
                deltaY = 1;
                sprite_index = s44_CaveGirlD;
                image_index = 1;
                image_speed = 0.2;
                moving = true;
            }
        }
    }
    else if (pressLeft)
    {
        obj = -4;
        
        for (var i = 1; i < 10; i++)
        {
            obj = instance_position(x - (16 * i), y, o44_MapNode);
            
            if (verify(obj))
                break;
        }
        
        if (verify(obj))
        {
            if (onWonNode || obj.winState == 1 || obj.winState == 2)
            {
                xFace = -1;
                deltaX = -1;
                sprite_index = s44_CaveGirlR;
                image_index = 1;
                image_speed = 0.2;
                moving = true;
            }
        }
    }
    else if (pressRight)
    {
        obj = -4;
        
        for (var i = 1; i < 10; i++)
        {
            obj = instance_position(x + (16 * i), y, o44_MapNode);
            
            if (verify(obj))
                break;
        }
        
        if (verify(obj))
        {
            if (onWonNode || obj.winState == 1 || obj.winState == 2)
            {
                xFace = 1;
                deltaX = 1;
                sprite_index = s44_CaveGirlR;
                image_index = 1;
                image_speed = 0.2;
                moving = true;
            }
        }
    }
}

if (moving)
{
    if (image_index == 1)
        scrSfx(o44__Game.soundStep[scrIRandomRange(0, 3)], 10);
    
    x += deltaX;
    y += deltaY;
    
    if (((x - 8) % 16) == 0 && ((y - 8) % 16) == 0)
    {
        var node = instance_place(x, y, o44_MapNode);
        
        if (node)
        {
            prevNode = node;
            o44__Game.currLevel = node.level;
            image_index = 0;
            image_speed = 0;
            deltaX = 0;
            deltaY = 0;
            moving = false;
        }
    }
}
