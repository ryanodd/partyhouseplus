var xv = camera_get_view_x(view_get_camera(0));
var yv = camera_get_view_y(view_get_camera(0));
var cb = 0;

if (rTrans == 1 || rTrans == 2 || gameend >= 2)
{
    if (tTrans <= 40)
        draw_clear_alpha(c_black, 1);
}

draw_rectangle_color(xv, yv, xv + 384, (yv + 16) - 1, cb, cb, cb, cb, false);
draw_rectangle_color(xv, yv + 200, xv + 384, yv + 216, cb, cb, cb, cb, false);
draw_rectangle_color(xv, yv, (xv + 64) - 1, yv + 216, cb, cb, cb, cb, false);
draw_rectangle_color(xv + 320, yv, xv + 384, yv + 216, cb, cb, cb, cb, false);
draw_sprite(s40_HudBorderH, 0, xv + 56, yv + 8);
draw_sprite(s40_HudBorderH, 0, xv + 56, yv + 200);
draw_sprite(s40_HudBorderV, 0, xv + 56, yv + 16);
draw_sprite(s40_HudBorderV, 0, xv + 320, yv + 16);

for (var i = 0; i < 2; i++)
{
    for (var j = 0; j < 4; j++)
    {
        var _img = 10;
        
        if (i == 0 && j == 0)
            _img = 9;
        
        draw_sprite(s40_Item, _img, xv + 16 + (16 * i), yv + 72 + (16 * j));
    }
}

draw_sprite(s40_HudDetail, 0, xv + 16, yv + 16);
draw_sprite_ext(s40_HudDetail, 0, xv + 16, yv + 48, 1, -1, 0, c_white, 1);
draw_sprite(s40_HudDetail, 0, xv + 16, yv + 64);
draw_sprite_ext(s40_HudDetail, 0, xv + 16, yv + 144, 1, -1, 0, c_white, 1);

for (var i = 0; i < 9; i++)
{
    if (itemBank[i])
    {
        var ii = i;
        
        if (ii == 7)
            ii = 0;
        else if (ii == 8)
            ii = 7;
        
        var xi = (ii % 2) * 16;
        var yi = (ii div 2) * 16;
        draw_sprite(s40_Item, i, xv + 16 + xi, yv + 72 + yi);
    }
}

draw_sprite(s40_Map, 0, xv + 16, yv + 168);

if (rTrans == 0)
{
    var _skullRoomX = 0;
    var _skullRoomY = 0;
    
    if (instance_exists(skullghost))
    {
        xm = floor(skullghost.x / 256) * 4;
        ym = floor(skullghost.y / 192) * 4;
        _skullRoomX = round(xm / 4);
        _skullRoomY = round(ym / 4);
        draw_sprite(s40_MapNode, 1, xv + 16 + xm, yv + 168 + ym);
    }
    
    var xm = floor((xv + 64) / 256) * 4;
    var ym = floor((yv + 16) / 192) * 4;
    var _playerRoomX = round(xm / 4);
    var _playerRoomY = round(ym / 4);
    
    if (ym < 32)
        draw_sprite(s40_MapNode, 0, xv + 16 + xm, yv + 168 + ym);
    
    if (_skullRoomX == 4 && _skullRoomY == 3 && _playerRoomX == 4 && _playerRoomY == 3)
    {
        draw_set_color(c_black);
        draw_rectangle(xv + 128, yv + 32, xv + 255, yv + 47, false);
        draw_set_color(global.palette[8]);
        scrSetFont(global.fontTall);
        draw_text_ce(xv + 192, yv + 32, scrStringManual("game_meta_message_40", 0), 4);
        scrFontDefault();
    }
}

for (var i = 0; i < 6; i++)
{
    var _img = 0;
    
    if (life <= i)
        _img = 1;
    
    draw_sprite(s40_HudLife, _img, xv + 336, yv + 16 + (32 * i));
}

draw_text(xv + 16, yv + 24, scrStringLimit("cash", 4));
pointsString = string_format(points, 4, 0);
pointsString = string_replace_all(pointsString, " ", "0");
draw_text(xv + 16, yv + 32, pointsString);

if (gameend >= 2)
{
    if (life < 6)
    {
        strPart1 = scrStringSplit("regular_end_1", 28, 0);
        strPart2 = scrStringSplit("regular_end_2", 28, 0);
        strPart3 = scrStringSplit("regular_end_3", 28, 0);
        var j = 0;
        
        for (var i = 0; i < array_length(strPart1); i++)
        {
            strCombined[j] = strPart1[i];
            j++;
        }
        
        repeat (2)
        {
            strCombined[j] = "";
            j++;
        }
        
        for (var i = 0; i < array_length(strPart2); i++)
        {
            strCombined[j] = strPart2[i];
            j++;
        }
        
        for (var i = 0; i < array_length(strCombined); i++)
            draw_text(xv + 64 + 16, yv + 16 + 16 + (8 * i), strCombined[i]);
    }
    else
    {
        strPart1 = scrStringSplit("cherry_end_1", 28, 0);
        strPart2 = scrStringSplit("cherry_end_2", 28, 0);
        strPart3 = scrStringSplit("cherry_end_3", 28, 0);
        var j = 0;
        
        for (var i = 0; i < array_length(strPart1); i++)
        {
            strCombined[j] = strPart1[i];
            j++;
        }
        
        repeat (2)
        {
            strCombined[j] = "";
            j++;
        }
        
        for (var i = 0; i < array_length(strPart2); i++)
        {
            strCombined[j] = strPart2[i];
            j++;
        }
        
        repeat (10)
        {
            strCombined[j] = "";
            j++;
        }
        
        for (var i = 0; i < array_length(strPart3); i++)
        {
            strCombined[j] = strPart3[i];
            j++;
        }
        
        for (var i = 0; i < array_length(strCombined); i++)
            draw_text(xv + 64 + 16, yv + 16 + 16 + (8 * i), strCombined[i]);
    }
}

if (gameover)
{
    scrSetFont(global.fontTall);
    draw_set_color(global.palette[15]);
    draw_text_bg_centered(xv + 192, yv + 96, scrStringEven("game", 4), 0, 8, 16, 0);
    draw_text_bg_centered(xv + 192, yv + 112, scrStringEven("over", 4), 0, 8, 16, 0);
    scrFontDefault();
}
