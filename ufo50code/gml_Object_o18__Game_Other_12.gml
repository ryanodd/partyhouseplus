if (state == GAMESTATE_GOTO_CUSTOM_LEVEL)
{
    set_view(3456, 672);
    scrDeactivateOutsideViewEx(0, 0, 0);
    mx = 0;
    my = 0;
    scrLoadGame();
    event_user(4);
    
    with (o18_pEdit)
    {
        if (o18__Game.playerType == 1)
            sprite_index = s18_Player2Icon;
        else
            sprite_index = s18_PlayerIcon;
        
        type = 0;
        x = 3568;
        y = 688;
        px = 0;
        py = 0;
    }
    
    if (editMode == EDIT_MODE_PLAY)
    {
        with (o18_PlayerEdit)
        {
            instance_create(x, y, o18_Player);
            visible = false;
        }
        
        o18_pEdit.visible = false;
        state = GAMESTATE_CUSTOM_LEVEL_TEST;
        saveLevelMap = true;
        scrBGM(bgm18_gameplay);
        bgmTrig = false;
    }
    else
    {
        state = GAMESTATE_CUSTOM_LEVEL_EDIT;
        substate = 0;
    }
}
else
{
    undoPointExists = false;
    levelX = 0;
    levelY = 0;
    
    switch (currLevel)
    {
        case -1:
            levelX = 0;
            levelY = 0;
            break;
        
        case 1:
            levelX = 0;
            levelY = 0;
            break;
        
        case 2:
            levelX = 5;
            levelY = 5;
            break;
        
        case 3:
            levelX = 2;
            levelY = 0;
            break;
        
        case 4:
            levelX = 3;
            levelY = 0;
            break;
        
        case 5:
            levelX = 4;
            levelY = 0;
            break;
        
        case 6:
            levelX = 5;
            levelY = 0;
            break;
        
        case 7:
            levelX = 0;
            levelY = 1;
            break;
        
        case 8:
            levelX = 7;
            levelY = 0;
            break;
        
        case 9:
            levelX = 6;
            levelY = 0;
            break;
        
        case 10:
            levelX = 1;
            levelY = 0;
            break;
        
        case 11:
            levelX = 2;
            levelY = 1;
            break;
        
        case 12:
            levelX = 5;
            levelY = 1;
            break;
        
        case 13:
            levelX = 3;
            levelY = 1;
            break;
        
        case 14:
            levelX = 4;
            levelY = 1;
            break;
        
        case 15:
            levelX = 6;
            levelY = 1;
            break;
        
        case 16:
            levelX = 7;
            levelY = 1;
            break;
        
        case 17:
            levelX = 4;
            levelY = 2;
            break;
        
        case 18:
            levelX = 0;
            levelY = 2;
            break;
        
        case 19:
            levelX = 1;
            levelY = 2;
            break;
        
        case 20:
            levelX = 2;
            levelY = 2;
            break;
        
        case 21:
            levelX = 3;
            levelY = 2;
            break;
        
        case 22:
            levelX = 5;
            levelY = 2;
            break;
        
        case 23:
            levelX = 6;
            levelY = 2;
            break;
        
        case 24:
            levelX = 7;
            levelY = 2;
            break;
        
        case 25:
            levelX = 1;
            levelY = 3;
            break;
        
        case 26:
            levelX = 7;
            levelY = 3;
            break;
        
        case 27:
            levelX = 0;
            levelY = 5;
            break;
        
        case 28:
            levelX = 2;
            levelY = 4;
            break;
        
        case 29:
            levelX = 4;
            levelY = 3;
            break;
        
        case 30:
            levelX = 5;
            levelY = 3;
            break;
        
        case 31:
            levelX = 4;
            levelY = 5;
            break;
        
        case 32:
            levelX = 3;
            levelY = 4;
            break;
        
        case 33:
            levelX = 3;
            levelY = 3;
            break;
        
        case 34:
            levelX = 2;
            levelY = 6;
            break;
        
        case 35:
            levelX = 6;
            levelY = 3;
            break;
        
        case 36:
            levelX = 0;
            levelY = 4;
            break;
        
        case 37:
            levelX = 1;
            levelY = 5;
            break;
        
        case 38:
            levelX = 4;
            levelY = 4;
            break;
        
        case 39:
            levelX = 2;
            levelY = 5;
            break;
        
        case 40:
            levelX = 5;
            levelY = 4;
            break;
        
        case 41:
            levelX = 2;
            levelY = 3;
            break;
        
        case 42:
            levelX = 6;
            levelY = 4;
            break;
        
        case 43:
            levelX = 1;
            levelY = 4;
            break;
        
        case 44:
            levelX = 7;
            levelY = 4;
            break;
        
        case 45:
            levelX = 3;
            levelY = 6;
            break;
        
        case 46:
            levelX = 0;
            levelY = 6;
            break;
        
        case 47:
            levelX = 4;
            levelY = 6;
            break;
        
        case 48:
            levelX = 3;
            levelY = 5;
            break;
        
        case 49:
            levelX = 1;
            levelY = 6;
            break;
        
        case 50:
            levelX = 7;
            levelY = 5;
            break;
    }
    
    var _xv = 384 * levelX;
    var _yv = 224 * levelY;
    set_view(_xv, _yv);
    instance_create(_xv + 16, _yv + 32, o18_KoalaDad);
    instance_create(_xv + 48, _yv + 112, o18_KoalaMom);
    instance_create(_xv + 16, _yv + 192, o18_KoalaBaby);
    scrDeactivateOutsideViewEx(0, 0, 0);
    scr18_SetDepth(_yv, true);
    state = GAMESTATE_NORMAL;
    saveLevelMap = true;
}
