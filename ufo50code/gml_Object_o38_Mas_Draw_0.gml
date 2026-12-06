if (lvInit)
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (state == 10 || state == 11)
{
    if (state == 10)
    {
        draw_sprite(bg38_UFO_II_map, 0, _xview, _yview);
        draw_sprite(s38_MapPart01, mapImg[0], _xview + 48, _yview + 24);
        draw_sprite(s38_MapPart01, mapImg[1], _xview + 64, _yview + 24);
        draw_sprite(s38_MapPart01, mapImg[2], _xview + 80, _yview + 16);
        draw_sprite(s38_MapPart01, mapImg[3], _xview + 240, _yview + 16);
        draw_sprite(s38_MapPart02, mapImg[4], _xview + 80, _yview + 64);
        draw_sprite(s38_MapPart03, mapImg[5], _xview + 336, _yview + 48);
    }
    
    if (global.g38_level > 100)
        draw_sprite(s38_MapNode, 0, xMap[0], yMap[0]);
    
    if (global.g38_level > 101)
    {
        if (global.g38_path[0] == 0)
        {
            draw_sprite(s38_MapNode, 0, xMap[1], yMap[1]);
            draw_sprite(s38_MapPaths, 0, xMap[0], yMap[0]);
        }
        else
        {
            draw_sprite(s38_MapNode, 0, xMap[2], yMap[2]);
            draw_sprite(s38_MapPaths, 1, xMap[0], yMap[0]);
        }
    }
    
    if (global.g38_level > 103)
    {
        if (global.g38_path[1] == 0)
        {
            draw_sprite(s38_MapNode, 0, xMap[3], yMap[3]);
            draw_sprite(s38_MapPaths, 2, xMap[1], yMap[1]);
        }
        else if (global.g38_path[1] == 1)
        {
            draw_sprite(s38_MapNode, 0, xMap[4], yMap[4]);
            draw_sprite(s38_MapPaths, 3, xMap[1], yMap[1]);
        }
        else if (global.g38_path[1] == 2)
        {
            draw_sprite(s38_MapNode, 0, xMap[4], yMap[4]);
            draw_sprite(s38_MapPaths, 4, xMap[2], yMap[2]);
        }
        else
        {
            draw_sprite(s38_MapNode, 0, xMap[5], yMap[5]);
            draw_sprite(s38_MapPaths, 5, xMap[2], yMap[2]);
        }
    }
    
    if (state == 10)
    {
        var _stage_num_string, _stage_name_string;
        
        if (global.g38_level == 100)
        {
            _stage_num_string = scrStringVal("stage_x", 1);
            _stage_name_string = scrString("stage_burrows");
        }
        else if (global.g38_level == 101 && mapSel == 0)
        {
            _stage_num_string = scrStringVal("stage_x", 2);
            _stage_name_string = scrString("stage_moire_woods");
        }
        else if (global.g38_level == 101 && mapSel == 1)
        {
            _stage_num_string = scrStringVal("stage_x", 2);
            _stage_name_string = scrString("stage_the_rink");
        }
        else if (global.g38_level == 102 && mapSel == 0)
        {
            _stage_num_string = scrStringVal("stage_x", 3);
            _stage_name_string = scrString("stage_vaalpolis");
        }
        else if ((global.g38_level == 102 && mapSel == 1) || (global.g38_level == 103 && mapSel == 0))
        {
            _stage_num_string = scrStringVal("stage_x", 3);
            _stage_name_string = scrString("stage_gut");
        }
        else if (global.g38_level == 103 && mapSel == 1)
        {
            _stage_num_string = scrStringVal("stage_x", 3);
            _stage_name_string = scrString("stage_temple_grounds");
        }
        else
        {
            _stage_num_string = scrStringVal("stage_x", 4);
            _stage_name_string = scrString("stage_crepelia");
        }
        
        draw_text(_xview + 160, _yview + 16, _stage_num_string);
        var _w_stage_name = string_length(_stage_name_string) * 8;
        var _x_stage_name = floor8((_xview + 192) - (_w_stage_name / 2));
        var _y_stage_name = _yview + 24;
        draw_rectangle_color(_x_stage_name, _y_stage_name, (_x_stage_name + _w_stage_name) - 1, (_y_stage_name + 16) - 1, c_black, c_black, c_black, c_black, 0);
        scrSetFont(global.fontTall);
        draw_text(_x_stage_name, _y_stage_name, _stage_name_string);
        scrSetFont(global.fontDefault);
    }
    
    if ((state == 10 && mapPDraw < 30) || (state == 11 && mapPDraw < 3))
    {
        var mapCursor;
        
        if (global.g38_level == 100)
        {
            mapCursor = 0;
        }
        else if (global.g38_level == 101)
        {
            mapCursor = 1 + mapSel;
            draw_sprite(s38_MapPaths, mapCursor - 1, xMap[0], yMap[0]);
        }
        else if (global.g38_level == 102)
        {
            mapCursor = 3 + mapSel;
            draw_sprite(s38_MapPaths, mapCursor - 1, xMap[1], yMap[1]);
        }
        else if (global.g38_level == 103)
        {
            mapCursor = 4 + mapSel;
            draw_sprite(s38_MapPaths, mapCursor, xMap[2], yMap[2]);
        }
        else if (global.g38_level == 104)
        {
            mapCursor = 6;
            draw_sprite(s38_MapPaths, 6, xMap[3], yMap[3]);
        }
        else if (global.g38_level == 105)
        {
            mapCursor = 6;
            draw_sprite(s38_MapPaths, 7, xMap[4], yMap[4]);
        }
        else
        {
            mapCursor = 6;
            draw_sprite(s38_MapPaths, 8, xMap[5], yMap[5]);
        }
        
        if (global.g38_level > 100 && global.g38_level < 104)
        {
            if (mapArrow == 1)
                draw_sprite(s38_MapArrow, 0, xMap[mapCursor] - 9, yMap[mapCursor] + 4);
            else
                draw_sprite(s38_MapArrow, 1, xMap[mapCursor] + 17, yMap[mapCursor] + 4);
        }
        
        draw_sprite(s38_MapNode, 1, xMap[mapCursor], yMap[mapCursor]);
    }
}

if (state == 0)
{
    var _xHud = _xview + 8;
    var _yHud = _yview + 8;
    var _yHudKey = _yHud;
    var _yHudLife = _yHud + 8;
    var _yHudFuel = _yHud + 16;
    var _yHudCoins = _yHud + 24;
    var _yHudStars = _yHud + 32;
    var _yHudItems = _yHud + 48;
    
    for (var i = 0; i < global.g38_livesMax; i++)
    {
        var lifeImg = 0;
        
        if (global.g38_lives <= global.g38_livesMax)
        {
            if (i < global.g38_lives)
                lifeImg = 1;
        }
        else if (i < (global.g38_lives - global.g38_livesMax))
        {
            lifeImg = 2;
        }
        else
        {
            lifeImg = 1;
        }
        
        if (i == 0 && global.g38_lives == 1 && tLifeBlink < 3)
            lifeImg = 0;
        
        draw_sprite(s38_HudLife, lifeImg, _xHud + (4 * i), _yHudLife);
    }
    
    var _fuelPerPip = 100;
    var fuelPip = floor(fuelDisplay / _fuelPerPip);
    var fuelMaxPip = floor(global.g38_fuelMax / _fuelPerPip);
    
    for (var i = 0; i < fuelMaxPip; i++)
    {
        var _x = _xHud + (4 * i);
        
        if (i < fuelPip)
        {
            draw_sprite(s38_HudFuel, 1, _x, _yHudFuel);
        }
        else
        {
            draw_sprite(s38_HudFuel, 0, _x, _yHudFuel);
            
            if (i == fuelPip)
            {
                var _fuelPipPercentage = (fuelDisplay - (_fuelPerPip * i)) / 100;
                var _spriteWidth = ceil(4 * _fuelPipPercentage);
                draw_sprite_part(s38_HudFuel, 1, 0, 0, _spriteWidth, 8, _x, _yHudFuel);
            }
        }
        
        if (fuelBuffer > 0)
        {
            _x = _xHud + (fuelMaxPip * 4);
            draw_set_color(global.palette[12]);
            draw_text(_x, _yHudFuel, "+" + string(fuelBuffer));
            draw_set_color(global.palette[0]);
        }
    }
    
    var fuelHeight = 8;
    var strCoin = string_format(coinDisplay, 4, 0);
    strCoin = string_replace_all(strCoin, " ", "0");
    draw_sprite(s38_Coin, 0, _xHud + 4, _yHudCoins + 4);
    draw_text(_xHud + 8, _yHudCoins, strCoin);
    
    if (coinBuffer > 0)
    {
        draw_set_color(global.palette[2]);
        draw_text(_xHud + 40, _yHudCoins, "+" + string(coinBuffer));
        draw_set_color(global.palette[0]);
    }
    
    for (var i = 0; i < 5; i++)
    {
        var starImg;
        
        if (starCount == 10)
            starImg = 3;
        else if ((i * 2) < (starCount - 1))
            starImg = 2;
        else if ((i * 2) == (starCount - 1))
            starImg = 1;
        else
            starImg = 0;
        
        draw_sprite(s38_HudStar, starImg, _xHud + 4 + (8 * i), _yHudStars + 4);
    }
    
    if (global.g38_item[ITEM_KEY])
        draw_sprite(s38_HudItem, 0, _xHud, _yHudKey);
    
    if (global.g38_item[ITEM_SCROLL] > 0)
    {
        for (var i = 0; i < global.g38_item[ITEM_SCROLL]; i++)
            draw_sprite(s38_HudItem, 1, _xHud + 8 + (8 * i), _yHudKey);
    }
    
    for (var i = 0; i < global.g38_hudItemCount; i++)
    {
        var _xOff = (i % 2) * 16;
        var _yOff = floor(i * 0.5) * 16;
        var _img = itemImg[global.g38_hudItem[i]];
        draw_sprite(s38_Item, _img, _xHud + _xOff, _yHudItems + _yOff);
    }
    
    if (tEnd > 0 && global.g38_lives > 0 && screenshake == 0)
    {
        scrSetFont(global.fontDigital);
        var stEnd = string_format(ceil(tEnd / 30), 2, 0);
        stEnd = string_replace(stEnd, " ", "0");
        var cc = 16777215;
        
        if (tEndFreeze > 0)
            cc = global.palette[19];
        
        draw_text_color((_xview + 192) - 13, _yview + 8, stEnd, cc, cc, cc, cc, 1);
        scrSetFont(global.fontDefault);
    }
    
    if (instance_exists(o38_Ufo))
    {
        if (global.g38_item[ITEM_COMPASS])
        {
            if (xDoorFairy != -1)
            {
                if (point_distance(o38_Ufo.x, o38_Ufo.y, xDoorFairy + 8, yDoorFairy + 8) > 48)
                {
                    var _pdir = point_direction(o38_Ufo.x, o38_Ufo.y, xDoorFairy + 8, yDoorFairy + 8);
                    var _x = round(o38_Ufo.x + lengthdir_x(16, _pdir));
                    var _y = round(o38_Ufo.y + lengthdir_y(16, _pdir));
                    var _pimg = round((_pdir + 45) / 45) - 1;
                    draw_sprite(s38_PointerC, _pimg, _x, _y);
                }
            }
            
            if (xDoorShop != -1)
            {
                if (point_distance(o38_Ufo.x, o38_Ufo.y, xDoorShop + 8, yDoorShop + 8) > 48)
                {
                    var _pdir = point_direction(o38_Ufo.x, o38_Ufo.y, xDoorShop + 8, yDoorShop + 8);
                    var _x = round(o38_Ufo.x + lengthdir_x(16, _pdir));
                    var _y = round(o38_Ufo.y + lengthdir_y(16, _pdir));
                    var _pimg = round((_pdir + 45) / 45) - 1;
                    draw_sprite(s38_PointerB, _pimg, _x, _y);
                }
            }
            
            if (instance_exists(o38_DoorGoal))
            {
                if (point_distance(o38_Ufo.x, o38_Ufo.y, o38_DoorGoal.x + 8, o38_DoorGoal.y + 8) > 48)
                {
                    var _pdir = point_direction(o38_Ufo.x, o38_Ufo.y, o38_DoorGoal.x + 8, o38_DoorGoal.y + 8);
                    var _x = round(o38_Ufo.x + lengthdir_x(16, _pdir));
                    var _y = round(o38_Ufo.y + lengthdir_y(16, _pdir));
                    var _pimg = round((_pdir + 45) / 45) - 1;
                    draw_sprite(s38_Pointer, _pimg, _x, _y);
                }
            }
        }
        else if (starCount == 10 && instance_exists(o38_DoorGoal))
        {
            if (point_distance(o38_Ufo.x, o38_Ufo.y, o38_DoorGoal.x + 8, o38_DoorGoal.y + 8) > 48)
            {
                var _pdir = point_direction(o38_Ufo.x, o38_Ufo.y, o38_DoorGoal.x + 8, o38_DoorGoal.y + 8);
                var _pimg = round((_pdir + 45) / 45) - 1;
                var _x = round(o38_Ufo.x + lengthdir_x(16, _pdir));
                var _y = round(o38_Ufo.y + lengthdir_y(16, _pdir));
                draw_sprite(s38_Pointer, _pimg, _x, _y);
            }
        }
    }
    
    if (tTrans > 0)
    {
        var _w = 16 * floor(tTrans * 0.5);
        draw_rectangle_color(_xview - 1, _yview - 1, (_xview + _w) - 1, _yview + 232, cb, cb, cb, cb, 0);
        draw_rectangle_color((_xview + 384) - _w, _yview - 1, _xview + 385, _yview + 232, cb, cb, cb, cb, 0);
    }
    
    if (tLvName > 0 && tLvName < 210)
    {
        var _s = lvName[global.g38_level];
        
        for (var i = 0; i < lvStringSiz; i++)
        {
            var _x = (_xview + 192 + (i * 8)) - (floor(lvStringSiz * 0.5) * 8);
            var _y = _yview + 80;
            draw_text(_x, _y, string_char_at(_s, i + 1));
        }
    }
}

if (tDeath >= 90)
{
    scrSetFont(global.fontTall);
    var _x = round((_xview + 160) / 8) * 8;
    var _y = round((_yview + 96) / 8) * 8;
    draw_text(_x, _y, scrStringManual("game_over", 8));
    scrSetFont(global.fontDefault);
}

if (state == 15 || state == 16 || state == 20 || state == 21 || state == 22 || state == 60)
    draw_clear_alpha(c_black, 1);

if (state == 50)
{
    var xText = _xview + 96;
    var yText = floor(_yview + yTextOff);
    var k = 0;
    
    for (var i = 0; i < array_length(csText[cutsType]); i++)
    {
        var _str = string_line_breaks(csText[cutsType][i], 25, 0);
        
        for (var j = 0; j < array_length(_str); j++)
        {
            var _y = yText + (8 * k);
            
            if (_y > (_yview + 208))
                break;
            
            draw_text(xText, _y, _str[j]);
            k++;
        }
    }
    
    if (cutsType == 0)
    {
        draw_sprite(s38_CutsIntro, 0, (_xview + 384) - 80, yText);
        draw_sprite(s38_CutsIntro, 1, _xview + 32, yText + 60);
        draw_sprite(s38_CutsIntro, 2, (_xview + 384) - 80, yText + 112);
    }
}
else if (state == 53)
{
    scrSetFont(global.fontTall);
    draw_text_centered(_xview + 192, _yview + 80, "FINAL GOLD: " + string(global.g38_coin), 8);
    scrSetFont(global.fontDefault);
}

if (state >= 50 && state <= 53 && cutsType > 0)
{
    var xText = _xview + 96;
    var yText = floor(_yview + yTextOff);
    draw_sprite(s38_CutsEnd, cutsType - 1, xText + 16, yText + 112);
}
