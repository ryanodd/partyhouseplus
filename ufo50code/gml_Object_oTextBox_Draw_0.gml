if (skipFrame)
{
    skipFrame = false;
    exit;
}

if (drawBorder)
{
    if (currStr == -1)
    {
        if (width == 0 || width == 384)
            scrDrawMenuBorder((x + 192) - boxDiff, y + 8, 16 + (boxDiff * 2), height);
        else
            scrDrawMenuBorder((x + (width / 2)) - boxDiff, y + 8, 16 + (boxDiff * 2), height);
    }
    else if (width == 0 || width == 384)
    {
        scrDrawMenuBorder(x + 8, y + 8, 368, height);
    }
    else
    {
        scrDrawMenuBorder(x + 8, y + 8, width, height);
    }
}

if (currStr > 0)
{
    draw_set_halign(fa_left);
    
    if (array_length(str) < 3)
        str[2] = "";
    
    if (array_length(str) < 2)
        str[1] = "";
    
    if (array_length(str) < 1)
        str[0] = "";
    
    if (currStr == 1)
        strPart1 = string_copy(str[0], 1, strCount);
    else
        strPart1 = str[0];
    
    if (currStr == 2)
        strPart2 = string_copy(str[1], 1, strCount);
    else if (currStr > 2)
        strPart2 = str[1];
    else
        strPart2 = "";
    
    if (currStr == 3)
        strPart3 = string_copy(str[2], 1, strCount);
    else if (currStr > 3)
        strPart3 = str[2];
    else
        strPart3 = "";
    
    var ty = 0;
    var tx = 8;
    
    if (global.currGameID == 12)
    {
        scrSetFont(global.fontFancyShort);
    }
    else if (global.currGameID == 39)
    {
        if (global.language == global.LANG_JAPANESE)
        {
            if (room == rmTitleScreens)
                scrSetFont(global.fontDefault_JP);
            else
                scrSetFont(global.fontKanji12);
        }
        else
        {
            scrSetFont(global.fontHandwriting);
        }
    }
    else if (fontType == 1)
    {
        scrSetFont(global.fontTall);
        ty = -4;
    }
    else
    {
        scrSetFont(global.fontDefault);
    }
    
    if (alignCenter)
    {
        strPart1 = string_even(strPart1, 1);
        strPart2 = string_even(strPart2, 1);
        strPart3 = string_even(strPart3, 1);
        
        if (fontHeight == 12)
        {
            draw_set_halign(fa_center);
            draw_text(round(x + (width / 2)) + tx, y + ty + 20, strPart1);
            draw_text(round(x + (width / 2)) + tx, y + ty + 20 + 12, strPart2);
            draw_text(round(x + (width / 2)) + tx, y + ty + 20 + 24, strPart3);
            draw_set_halign(fa_left);
        }
        else
        {
            scrDrawTextInput(round(x + (width / 2)) + tx, y + ty + 20, strPart1, 0, 0, true);
            scrDrawTextInput(round(x + (width / 2)) + tx, y + ty + 20 + 16, strPart2, 0, 0, true);
            scrDrawTextInput(round(x + (width / 2)) + tx, y + ty + 20 + 32, strPart3, 0, 0, true);
        }
    }
    else if (fontHeight == 12)
    {
        scrDrawTextInput(x + 24, y + ty + 20, strPart1, 0, 0, 0);
        scrDrawTextInput(x + 24, y + ty + 20 + 12, strPart2, 0, 0, 0);
        scrDrawTextInput(x + 24, y + ty + 20 + 24, strPart3, 0, 0, 0);
    }
    else
    {
        scrDrawTextInput(x + 24, y + ty + 20, strPart1, 0, 0, 0);
        scrDrawTextInput(x + 24, y + ty + 20 + 16, strPart2, 0, 0, 0);
        scrDrawTextInput(x + 24, y + ty + 20 + 32, strPart3, 0, 0, 0);
    }
}

if (header)
{
    scrDrawMenuBorder((x + floor(width / 2)) - 96, y - 24, 192, 32);
    scrSetFont(global.fontTall);
    draw_text_centered(x + floor(width / 2), (y - 24) + 8, headerStr, 8);
    scrSetFont(global.fontDefault);
}

if (opened)
{
    if (yesNo)
    {
        var _y = yesStr;
        var _n = noStr;
        var _w = 8 * max(string_length(_y), string_length(_n));
        scrDrawMenuBorder(yesNoPosX - (_w + 24), yesNoPosY, _w + 24, 48);
        var _yOff = 0;
        
        if (fontHeight == 12)
            _yOff = -4;
        
        if (yesNoSel == 0)
            draw_set_color(global.palette[3]);
        
        draw_text(yesNoPosX - ((_w / 2) + 12) - round((string_length(_y) * 8) / 2), yesNoPosY + 12 + _yOff, _y);
        draw_set_color(global.palette[0]);
        
        if (yesNoSel == 1)
            draw_set_color(global.palette[3]);
        
        draw_text(yesNoPosX - ((_w / 2) + 12) - round((string_length(_n) * 8) / 2), yesNoPosY + 30 + _yOff, _n);
        draw_set_color(global.palette[0]);
        
        if (yesNoSel == 0)
            draw_sprite(yesNoSprite, 0, yesNoPosX - (_w + 36) - 3, yesNoPosY + 9);
        else
            draw_sprite(yesNoSprite, 0, yesNoPosX - (_w + 36) - 3, yesNoPosY + 27);
    }
    else if (!autoClose)
    {
        draw_sprite(sArrowMore, 0, (x + width) - 44, (y + height) - 2);
    }
}

if (global.currGameID == 39)
    scrSetFont(global.fontFancyShort);
else if (global.currGameID == 12)
    scrSetFont(global.fontGrimstone);
else
    scrSetFont(global.fontDefault);
