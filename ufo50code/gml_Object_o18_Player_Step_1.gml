if (!verify(oGame))
    exit;

if (verify(o18__Game))
{
    if (o18__Game.playerType == 0 && sprite_index == s18_Player2StandD)
        sprite_index = s18_PlayerStandD;
    
    if (o18__Game.playerType == 1 && sprite_index == s18_PlayerStandD)
        sprite_index = s18_Player2StandD;
}
else
{
    exit;
}

if (tBlink > 0)
    tBlink--;

if (instance_exists(oTextBox))
    exit;

if (skipFrame)
{
    skipFrame = false;
    exit;
}

if (o18__Game.state < o18__Game.GAMESTATE_NORMAL)
    exit;

if (sprite_index == s18_PlayerSpin || sprite_index == s18_Player2Spin)
    exit;

if (!visible)
    exit;

if (o18__Game.state == 100 || o18__Game.state == 101 || o18__Game.state >= 1000)
{
    if (moveTimer > 0)
    {
        moveTimer -= 1;
        x += deltaX;
        y += deltaY;
    }
    
    exit;
}

scrGetInput(0);

if (moveTimer > 0)
{
    moveTimer -= 1;
    x += deltaX;
    y += deltaY;
    moveUpdate = true;
    levelNameSound = 0;
    
    if (moveTimer == 0)
    {
        if (!o18__Game.undoPointExists)
        {
            with (o18__Game)
                saveUndoMap = true;
        }
    }
}
else
{
    var obj = instance_place(x, y, o18_ExitEdit);
    
    if (instance_exists(obj))
    {
        o18__Game.state = -3;
        o18__Game.substate = 0;
        x = 3200;
        y = 752;
        set_view(2688, 1344);
    }
}

if (o18__Game.state == 200)
{
    leftBorder = 3088;
    rightBorder = 3440;
    upBorder = 688;
    downBorder = 880;
}
else if (o18__Game.currLevel == 0)
{
    leftBorder = 3184;
    rightBorder = room_width - 32;
    upBorder = 16;
    downBorder = 656;
}
else
{
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    leftBorder = _xv + 112;
    rightBorder = (_xv + 384) - 32;
    upBorder = _yv + 16;
    downBorder = (_yv + 216) - 8;
}

if (moveTimer > 0)
{
    if (o18__Game.playerType == 0)
    {
        if (deltaX < 0)
            sprite_index = s18_PlayerStandL;
        else if (deltaX > 0)
            sprite_index = s18_PlayerStandR;
        else if (deltaY < 0)
            sprite_index = s18_PlayerStandU;
        else if (deltaY > 0)
            sprite_index = s18_PlayerStandD;
    }
    else if (deltaX < 0)
    {
        sprite_index = s18_Player2StandL;
    }
    else if (deltaX > 0)
    {
        sprite_index = s18_Player2StandR;
    }
    else if (deltaY < 0)
    {
        sprite_index = s18_Player2StandU;
    }
    else if (deltaY > 0)
    {
        sprite_index = s18_Player2StandD;
    }
}
else if (o18__Game.playerType == 0)
{
    if (holdLeft)
    {
        sprite_index = s18_PlayerStandL;
        image_speed = 0.15;
    }
    else if (holdRight)
    {
        sprite_index = s18_PlayerStandR;
        image_speed = 0.15;
    }
    else if (holdUp)
    {
        sprite_index = s18_PlayerStandU;
        image_speed = 0.15;
    }
    else if (holdDown)
    {
        sprite_index = s18_PlayerStandD;
        image_speed = 0.15;
    }
    else
    {
        image_speed = 0;
        image_index = 0;
    }
}
else if (holdLeft)
{
    sprite_index = s18_Player2StandL;
    image_speed = 0.15;
}
else if (holdRight)
{
    sprite_index = s18_Player2StandR;
    image_speed = 0.15;
}
else if (holdUp)
{
    sprite_index = s18_Player2StandU;
    image_speed = 0.15;
}
else if (holdDown)
{
    sprite_index = s18_Player2StandD;
    image_speed = 0.15;
}
else
{
    image_speed = 0;
    image_index = 0;
}

saveUndoMap = false;

if (moveTimer == 0)
{
    if (pressLeft || pressRight || pressUp || pressDown)
    {
        with (o18__Game)
            event_user(11);
    }
}

tx = 0;
ty = 0;
td = 0;

if (holdLeft && !moveTimer && x > leftBorder && !instance_position(x - 16, y, obj_floor))
{
    tx = -1;
    ty = 0;
    td = 180;
}
else if (holdRight && !moveTimer && x < rightBorder && !instance_position(x + 16, y, obj_floor))
{
    tx = 1;
    ty = 0;
    td = 0;
}
else if (holdUp && !moveTimer && y > upBorder && !instance_position(x, y - 16, obj_floor))
{
    tx = 0;
    ty = -1;
    td = 90;
}
else if (holdDown && !moveTimer && (y + 16) < downBorder && !instance_position(x, y + 16, obj_floor))
{
    tx = 0;
    ty = 1;
    td = 270;
}

with (o18_Frog)
{
    tx = o18_Player.tx;
    ty = o18_Player.ty;
    td = o18_Player.td;
}

if (tx != 0 || ty != 0)
{
    global.solutionState = false;
    
    if (o18__Game.state == 0 && o18__Game.currLevel == 0)
    {
        var obj = instance_position(x + (tx * 16), y + (ty * 16), o18__Gate);
        
        if (verify(obj))
        {
            if (o18__Game.levelsCompleted >= obj.val)
            {
                moveTimer = 16;
                deltaX = tx;
                deltaY = ty;
            }
        }
        else
        {
            moveTimer = 16;
            deltaX = tx;
            deltaY = ty;
        }
    }
    else
    {
        var obj = instance_position(x + (tx * 16), y + (ty * 16), o18__Block);
        
        if (verify(obj))
        {
            obj.add = false;
            
            if (obj.color != 10)
            {
                with (obj)
                {
                    if (scr18_BlockMove(o18_Player.td))
                    {
                        moveTimer = 16;
                        deltaX = o18_Player.tx;
                        deltaY = o18_Player.ty;
                        
                        if (color == -2 && !add)
                            sub = true;
                        else
                            sub = false;
                    }
                    else if (obj.movedTrig)
                    {
                        scrSfx(sfx_bonk06, 10);
                    }
                }
                
                if (obj.moveTimer > 0)
                {
                    moveTimer = 16;
                    deltaX = tx;
                    deltaY = ty;
                }
            }
        }
        else
        {
            obj = instance_position(x + (tx * 16), y + (ty * 16), o18__OneWay);
            b = true;
            
            if (verify(obj))
            {
                if ((obj.direction - 180) == td)
                    b = false;
                else if ((td - 180) == obj.direction)
                    b = false;
            }
            
            obj = instance_position(x + (tx * 16), y + (ty * 16), o18_Door);
            
            if (verify(obj))
            {
                if (!obj.open)
                    b = false;
            }
            
            obj = instance_position(x + (tx * 16), y + (ty * 16), o18_Frog);
            
            if (verify(obj))
                b = false;
            
            obj = instance_position(x + (tx * 16), y + (ty * 16), o18__Gate);
            
            if (verify(obj))
            {
                if (!obj.open)
                    b = false;
            }
            
            if (b)
            {
                moveTimer = 16;
                deltaX = tx;
                deltaY = ty;
            }
        }
    }
    
    if (moveTimer == 0)
    {
        with (o18_Frog)
        {
            tx = 0;
            ty = 0;
            td = 0;
        }
    }
}
else
{
    var obj = instance_position(x, y, o18__Gate);
    
    if (verify(obj))
        global.solutionState = true;
    else
        global.solutionState = false;
}

if (o18__Game.currLevel == 0)
{
    if (moveTimer == 0)
    {
        var levelWarp = instance_position(x + 8, y + 8, o18_LevelWarp);
        
        if (verify(levelWarp))
        {
            if (levelNameSound == 0)
            {
                scrSfx(sfx_navi05, 50);
                levelNameSound = 1;
            }
        }
        
        if (fire2pressed && !frameDelay)
        {
            if (canCheck)
            {
                var checkObj = -1;
                
                if (sprite_index == s18_PlayerStandR || sprite_index == s18_Player2StandR)
                    checkObj = instance_place(x + 16, y, o18_Worm);
                else if (sprite_index == s18_PlayerStandU || sprite_index == s18_Player2StandU)
                    checkObj = instance_place(x, y - 16, o18_Worm);
                else if (sprite_index == s18_PlayerStandL || sprite_index == s18_Player2StandL)
                    checkObj = instance_place(x - 16, y, o18_Worm);
                else
                    checkObj = instance_place(x, y + 16, o18_Worm);
                
                if (instance_exists(checkObj))
                {
                    frameDelay = true;
                    checkObj.activate = true;
                    canCheck = false;
                }
            }
            
            if (verify(levelWarp))
            {
                if (!oGame.fadeOut)
                {
                    o18__Game.currLevel = levelWarp.level;
                    o18__Game.currName = levelWarp.name;
                    
                    with (o18__Game)
                    {
                        muteBGM();
                        bgmTrig = false;
                        scrSfx(sfx_select02, 80);
                        oGame.fadeOut = true;
                        
                        if (state == GAMESTATE_CUSTOM_LOBBY)
                            state = GAMESTATE_GOTO_CUSTOM_LEVEL;
                        else
                            state = GAMESTATE_GOTO_LEVEL;
                        
                        scr18_Visibility(0);
                        mapX = other.x;
                        mapY = other.y;
                    }
                }
                
                exit;
            }
        }
        else
        {
            frameDelay = false;
        }
    }
}
else if (fire1pressed && !ds_list_empty(o18__Game.undoList))
{
    var _xv = camera_get_view_x(view_get_camera(0));
    var _yv = camera_get_view_y(view_get_camera(0));
    scrSfx(sfx_reverse00, 60);
    moveUpdate = false;
    
    with (o18__Game)
    {
        playerSprite = o18_Player.sprite_index;
        
        if (instance_exists(o18_Frog))
            frogSprite = o18_Frog.sprite_index;
        
        with (o18__Block)
            instance_destroy();
        
        with (o18_Player)
            instance_destroy();
        
        with (o18_Frog)
            instance_destroy();
        
        if (undoPointExists && undoPointIndex != -1)
        {
            loadMap = ds_list_find_value(undoList, undoPointIndex);
            var i = ds_list_size(undoList) - 1;
            
            while (i > undoPointIndex)
            {
                ds_list_delete(undoList, i);
                i--;
            }
        }
        else
        {
            loadMap = ds_list_find_value(undoList, ds_list_size(undoList) - 1);
            ds_list_delete(undoList, ds_list_size(undoList) - 1);
        }
        
        for (var j = 0; j < 12; j++)
        {
            for (var i = 0; i < 16; i++)
            {
                var n = loadMap[i + (j * 16)];
                var _x = _xv + 112 + (i * 16);
                var _y = _yv + 16 + (j * 16);
                
                if (n == 0)
                {
                    instance_create(_x, _y, o18_BlockStar);
                }
                else if (n == 1)
                {
                    instance_create(_x, _y, o18_BlockRed1);
                }
                else if (n == 2)
                {
                    instance_create(_x, _y, o18_BlockRed2);
                }
                else if (n == 3)
                {
                    instance_create(_x, _y, o18_BlockRed3);
                }
                else if (n == 4)
                {
                    instance_create(_x, _y, o18_BlockRed4);
                }
                else if (n == 10)
                {
                    instance_create(_x, _y, o18_BlockBlue1);
                }
                else if (n == 20)
                {
                    instance_create(_x, _y, o18_BlockBlue2);
                }
                else if (n == 30)
                {
                    instance_create(_x, _y, o18_BlockBlue3);
                }
                else if (n == 40)
                {
                    instance_create(_x, _y, o18_BlockBlue4);
                }
                else if (n == -5)
                {
                    instance_create(_x, _y, o18_Block5);
                }
                else if (n == -2)
                {
                    instance_create(_x, _y, o18_BlockBlack1);
                }
                else if (n == -4)
                {
                    instance_create(_x, _y, o18_BlockBlack2);
                }
                else if (n == -6)
                {
                    instance_create(_x, _y, o18_BlockBlack3);
                }
                else if (n == -8)
                {
                    instance_create(_x, _y, o18_BlockBlack4);
                }
                else if (n == 9)
                {
                    var obj = instance_create(_x, _y, o18_Player);
                    obj.sprite_index = playerSprite;
                }
                else if (n == 11)
                {
                    var obj = instance_create(_x, _y, o18_Frog);
                    obj.sprite_index = frogSprite;
                }
            }
        }
        
        scr18_Visibility(1);
        
        if (currLevel >= 1 && currLevel <= 50)
            numUndos++;
    }
}
else if (fire2pressed && moveTimer == 0)
{
    scrSfx(sfx_navi01, 40);
    
    with (o18__Game)
    {
        prevState = state;
        state = GAMESTATE_GAME_MENU;
        skipFrame = true;
    }
}

if (!canCheck)
    canCheck = true;
