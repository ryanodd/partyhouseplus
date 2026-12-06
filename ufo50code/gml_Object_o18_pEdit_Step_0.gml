if (skipFrame)
{
    skipFrame = false;
    exit;
}

if (o18__Game.state != 201)
    exit;

if (!visible)
    exit;

if (tBlink > 0)
    tBlink--;

if (type == 0)
{
    if (o18__Game.playerType == 1)
        sprite_index = s18_Player2Icon;
    else
        sprite_index = s18_PlayerIcon;
}

editNo = false;

if (type == 2)
{
    if (px > 14 || py > 10)
        editNo = true;
    
    var obj = instance_place(x, y, o18_Flowers);
    
    if (instance_exists(obj))
    {
        if (x != obj.x || y != obj.y)
            editNo = true;
    }
    
    obj = instance_place(x, y, o18_Fountain);
    
    if (instance_exists(obj))
    {
        if (x != obj.x || y != obj.y)
            editNo = true;
    }
}
else if (type == 3)
{
    if (px > 13 || py > 9)
        editNo = true;
    
    var obj = instance_place(x, y, o18_Flowers);
    
    if (instance_exists(obj))
    {
        if (x != obj.x || y != obj.y)
            editNo = true;
    }
    
    obj = instance_place(x, y, o18_Fountain);
    
    if (instance_exists(obj))
    {
        if (x != obj.x || y != obj.y)
            editNo = true;
    }
}
else
{
    var obj = instance_place(x, y, o18_Flowers);
    
    if (instance_exists(obj))
    {
        if (x != obj.x || y != obj.y)
            editNo = true;
    }
    
    obj = instance_place(x, y, o18_Fountain);
    
    if (instance_exists(obj))
    {
        if (x != obj.x || y != obj.y)
            editNo = true;
    }
}

if (o18__Game.substate != 0)
    exit;

scrGetInput(0);
var _moved = false;

if (pressLeft)
{
    x -= 16;
    px -= 1;
    _moved = true;
}
else if (pressRight)
{
    x += 16;
    px += 1;
    _moved = true;
}
else if (pressUp)
{
    y -= 16;
    py -= 1;
    _moved = true;
}
else if (pressDown)
{
    y += 16;
    py += 1;
    _moved = true;
}

if (x < leftBorder)
{
    scrSfx(sfx_navi01, 40);
    o18__Game.substate = 1;
    x = leftBorder;
    px = 0;
    visible = false;
}
else if (x > rightBorder)
{
    x = rightBorder;
    px = 15;
}

if (y < upBorder)
{
    y = upBorder;
    py = 0;
}
else if (y > downBorder)
{
    y = downBorder;
    py = 11;
}

if (_moved)
{
}
else if (fire1pressed)
{
    scrSfx(sfx_land00, 25);
    type += 1;
    
    if (type > 27)
        type = 0;
    
    switch (type)
    {
        case 0:
            if (o18__Game.playerType == 1)
                sprite_index = s18_Player2Icon;
            else
                sprite_index = s18_PlayerIcon;
            
            break;
        
        case 1:
            sprite_index = s18_BushIcon;
            break;
        
        case 2:
            sprite_index = s18_Flowers;
            break;
        
        case 3:
            sprite_index = s18_Fountain;
            break;
        
        case 4:
            sprite_index = s18_EraserIcon;
            break;
        
        case 5:
            sprite_index = s18_BlockRed1;
            break;
        
        case 6:
            sprite_index = s18_BlockRed2;
            break;
        
        case 7:
            sprite_index = s18_BlockRed3;
            break;
        
        case 8:
            sprite_index = s18_BlockRed4;
            break;
        
        case 9:
            sprite_index = s18_Block5Icon;
            break;
        
        case 10:
            sprite_index = s18_BlockBlack1;
            break;
        
        case 11:
            sprite_index = s18_BlockBlack2;
            break;
        
        case 12:
            sprite_index = s18_BlockBlack3;
            break;
        
        case 13:
            sprite_index = s18_BlockBlack4;
            break;
        
        case 14:
            sprite_index = s18_BlockBlue1;
            break;
        
        case 15:
            sprite_index = s18_BlockBlue2;
            break;
        
        case 16:
            sprite_index = s18_BlockBlue3;
            break;
        
        case 17:
            sprite_index = s18_BlockBlue4;
            break;
        
        case 18:
            sprite_index = s18_Rocks;
            break;
        
        case 19:
            sprite_index = s18_OneWayU;
            break;
        
        case 20:
            sprite_index = s18_OneWayD;
            break;
        
        case 21:
            sprite_index = s18_OneWayL;
            break;
        
        case 22:
            sprite_index = s18_OneWayR;
            break;
        
        case 23:
            sprite_index = s18_Door;
            break;
        
        case 24:
            sprite_index = s18_TileSwitch;
            break;
        
        case 25:
            sprite_index = s18_FrogIcon;
            break;
        
        case 26:
            sprite_index = s18_TileStar;
            break;
        
        case 27:
            sprite_index = s18_BlockStarIcon;
            break;
    }
}
else if (fire2pressed)
{
    if (editNo)
    {
        scrSfx(sfx_nope02, 30);
    }
    else
    {
        if (type == 4)
            scrSfx(sfx_reverse00, 30);
        else
            scrSfx(sfx_switch00, 30);
        
        tBlink = 2;
        scr18_EditDeleteTile(x, y);
        m = true;
        var o = -4;
        
        switch (type)
        {
            case 0:
                with (o18_PlayerEdit)
                    instance_destroy();
                
                for (j = 0; j < 12; j++)
                {
                    for (i = 0; i < 16; i++)
                    {
                        if (o18__Game.mapEdit[i + (j * 16)] == o18__Game.EDIT_PLAYER)
                            o18__Game.mapEdit[i + (j * 16)] = 0;
                    }
                }
                
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_PLAYER;
                o = instance_create(x, y, o18_PlayerEdit);
                break;
            
            case 1:
                instance_create(x, y, o18_Bush);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BUSH;
                break;
            
            case 2:
                if (px < 15 && py < 11 && !instance_place(x, y, o18_Flowers) && !instance_place(x, y, o18_Fountain))
                {
                    scr18_EditDeleteTile(x + 16, y);
                    scr18_EditDeleteTile(x, y + 16);
                    scr18_EditDeleteTile(x + 16, y + 16);
                    o18__Game.mapEdit[px + 1 + (py * 16)] = 0;
                    o18__Game.mapEdit[px + ((py + 1) * 16)] = 0;
                    o18__Game.mapEdit[px + 1 + ((py + 1) * 16)] = 0;
                    instance_create(x, y, o18_Flowers);
                    o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_FLOWERS;
                }
                else
                {
                    m = false;
                }
                
                break;
            
            case 3:
                if (px < 14 && py < 10 && !instance_place(x, y, o18_Flowers) && !instance_place(x, y, o18_Fountain))
                {
                    scr18_EditDeleteTile(x + 16, y);
                    scr18_EditDeleteTile(x + 32, y);
                    scr18_EditDeleteTile(x, y + 16);
                    scr18_EditDeleteTile(x + 16, y + 16);
                    scr18_EditDeleteTile(x + 32, y + 16);
                    scr18_EditDeleteTile(x, y + 32);
                    scr18_EditDeleteTile(x + 16, y + 32);
                    scr18_EditDeleteTile(x + 32, y + 32);
                    o18__Game.mapEdit[px + 1 + (py * 16)] = 0;
                    o18__Game.mapEdit[px + 2 + (py * 16)] = 0;
                    o18__Game.mapEdit[px + ((py + 1) * 16)] = 0;
                    o18__Game.mapEdit[px + 1 + ((py + 1) * 16)] = 0;
                    o18__Game.mapEdit[px + 2 + ((py + 1) * 16)] = 0;
                    o18__Game.mapEdit[px + ((py + 2) * 16)] = 0;
                    o18__Game.mapEdit[px + 1 + ((py + 2) * 16)] = 0;
                    o18__Game.mapEdit[px + 2 + ((py + 2) * 16)] = 0;
                    instance_create(x, y, o18_Fountain);
                    o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_FOUNTAIN;
                }
                
                break;
            
            case 4:
                scr18_EditDeleteTile(x, y);
                o18__Game.mapEdit[px + (py * 16)] = 0;
                break;
            
            case 5:
                o = instance_create(x, y, o18_BlockRed1);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_R1;
                break;
            
            case 6:
                o = instance_create(x, y, o18_BlockRed2);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_R2;
                break;
            
            case 7:
                o = instance_create(x, y, o18_BlockRed3);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_R3;
                break;
            
            case 8:
                o = instance_create(x, y, o18_BlockRed4);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_R4;
                break;
            
            case 9:
                o = instance_create(x, y, o18_Block5);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_5;
                break;
            
            case 10:
                o = instance_create(x, y, o18_BlockBlack1);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_BK1;
                break;
            
            case 11:
                o = instance_create(x, y, o18_BlockBlack2);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_BK2;
                break;
            
            case 12:
                o = instance_create(x, y, o18_BlockBlack3);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_BK3;
                break;
            
            case 13:
                o = instance_create(x, y, o18_BlockBlack4);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_BK4;
                break;
            
            case 14:
                o = instance_create(x, y, o18_BlockBlue1);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_BL1;
                break;
            
            case 15:
                o = instance_create(x, y, o18_BlockBlue2);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_BL2;
                break;
            
            case 16:
                o = instance_create(x, y, o18_BlockBlue3);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_BL3;
                break;
            
            case 17:
                o = instance_create(x, y, o18_BlockBlue4);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_BLOCK_BL4;
                break;
            
            case 18:
                o = instance_create(x, y, o18_Rocks);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_ROCKS;
                break;
            
            case 19:
                o = instance_create(x, y, o18_OneWayU);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_ONEWAY_U;
                break;
            
            case 20:
                o = instance_create(x, y, o18_OneWayD);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_ONEWAY_D;
                break;
            
            case 21:
                o = instance_create(x, y, o18_OneWayL);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_ONEWAY_L;
                break;
            
            case 22:
                o = instance_create(x, y, o18_OneWayR);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_ONEWAY_R;
                break;
            
            case 23:
                o = instance_create(x, y, o18_Door);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_DOOR;
                break;
            
            case 24:
                o = instance_create(x, y, o18_TileSwitch);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_SWITCH;
                break;
            
            case 25:
                o = instance_create(x, y, o18_Frog);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_FROG;
                break;
            
            case 26:
                o = instance_create(x, y, o18_TileStar);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_STAR;
                o.active = true;
                break;
            
            case 27:
                o = instance_create(x, y, o18_BlockStar);
                o18__Game.mapEdit[px + (py * 16)] = o18__Game.EDIT_STAR_BLOCK;
                break;
        }
        
        if (o != -4)
        {
            if (instance_exists(o))
                o.visible = true;
        }
        
        scr18_SetDepth(camera_get_view_y(view_get_camera(0)), true);
    }
}
else if (fire1)
{
    holdCount += 1;
    
    if (holdCount >= 40)
    {
        scrSfx(sfx_navi05, 20);
        
        with (o18__Game)
        {
            menuSel = 0;
            mx = 3552;
            my = 686;
            substate = 2;
        }
        
        visible = false;
        holdCount = 0;
    }
}

if (!fire1)
    holdCount = 0;
