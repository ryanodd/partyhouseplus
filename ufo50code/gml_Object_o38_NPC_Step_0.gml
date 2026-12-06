if (!init)
{
    event_user(0);
    init = true;
}

if (!active)
    exit;

if (state == 1)
{
    t++;
    
    if (t == 1)
        event_user(1);
    
    if (t == 30)
    {
        t = 0;
        state++;
    }
}
else if (state == 2 || state == 3)
{
    if (t++ == 2)
    {
        t = 0;
        chrNum[stNum]++;
        
        if (state == 2)
            stPart[stNum] = string_copy(text[stNum], 1, chrNum[stNum]);
        else
            stPart[stNum] = string_copy(textNoGold[stNum], 1, chrNum[stNum]);
        
        if (chrNum[stNum] >= stLength[stNum])
        {
            if (type == TYPE_CENTERED)
            {
                if (!selected || !respondToSelection)
                {
                    if (stNum == 0)
                        stNum++;
                    else
                        state = 10;
                }
                else if (stNum == 2)
                {
                    stNum++;
                }
                else
                {
                    state = 20;
                }
            }
            else if (type == TYPE_SIDE)
            {
                if (stNum < 3)
                    stNum++;
                else
                    state = 20;
            }
        }
    }
}

if (!selected)
{
    for (var i = 0; i < itemTot; i++)
    {
        if (item[i] >= 0 && itemAvailable[i])
        {
            var _x = xFirstItem + (48 * i);
            var pshop = collision_rectangle(_x, y + 128, _x + 16, y + 144, oPlayer, 0, 0);
            
            if (verify(pshop))
            {
                if (pshop.damaged == 0)
                {
                    if (global.g38_coin >= price[i])
                    {
                        scr38_ResourceSpend(0, price[i]);
                        scr38_ItemGet(item[i]);
                        
                        if (item[i] == ITEM_SCROLL)
                        {
                            var _branch;
                            
                            if (global.g38_level == 1)
                                _branch = 0;
                            else
                                _branch = 1;
                            
                            global.g38_sagePath[_branch] = sagePath;
                        }
                        
                        selected = true;
                        
                        if (respondToSelection)
                        {
                            stNum = 2;
                            t = 0;
                            state = 2;
                        }
                        
                        break;
                    }
                    else
                    {
                        textNoGold = scrStringSplit("not_enough_gold", TEXT_CHARS_SHOP, TEXT_LINES_SHOP);
                        
                        for (var j = 0; j < 2; j++)
                            stLength[j] = string_length(textNoGold[j]);
                        
                        stPart[0] = "";
                        stPart[1] = "";
                        chrNum[0] = 0;
                        chrNum[1] = 0;
                        stNum = 0;
                        state = 3;
                    }
                }
            }
        }
    }
}

if (num == 8 || num == 9)
{
    event_user(3);
    exit;
}

var pbul;

if (type == TYPE_CENTERED)
    pbul = collision_rectangle(camera_get_view_x(view_get_camera(0)) + 160, y + 32, (camera_get_view_x(view_get_camera(0)) + 384) - 160, y + 80, o38__PGun, 0, 0);
else if (type == TYPE_SIDE)
    pbul = collision_rectangle(x + 240, y + 64, x + 320, y + 176, o38__PGun, 0, 0);

if (verify(pbul))
{
    if (verify(oPlayer) && instance_number(o38_Bullet01) < 6)
    {
        with (o38_Mas)
        {
            if (stateBGM < 2)
            {
                muteBGM();
                stateBGM = 2;
            }
            
            scrSfx(soundRevengeShot, 50);
        }
        
        var _dir = round(point_direction(pbul.x, pbul.y, oPlayer.x, oPlayer.y + 16) / 15) * 15;
        _dir += (scrIRandomRange(-2, 2) * 15);
        var bul = instance_create(pbul.x, pbul.y, o38_Bullet01);
        bul.direction = _dir;
        bul.speed = 1.5;
        var fx = scrFX(s38_WhiteBall, 0.5, pbul.x, bul.y);
        fx.depth = -10;
    }
    
    if (num == 10)
    {
        if (life > 0)
            life -= 1;
    }
    
    with (pbul)
        instance_destroy();
    
    if (life == 0)
    {
        if (num == 10)
            stPart = string_line_breaks(scrStringManual("game_meta_message_38", 0), 20, 4);
    }
    else
    {
        stPart[0] = "";
        stPart[1] = "";
        stPart[2] = "";
        stPart[3] = "";
    }
    
    selected = true;
    state = 9;
}
