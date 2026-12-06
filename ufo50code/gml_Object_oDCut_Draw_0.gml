if (instance_exists(oGame) && oGame.fadeIn)
    exit;

var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (fontType == 0)
    scrSetFont(global.fontDefault);
else if (fontType == 1)
    scrSetFont(global.fontTall);
else if (fontType == 2)
    scrSetFont(global.fontFancyShort);
else if (fontType == -1)
    scrSetFont(fontCustom);

draw_set_colour(fontColor);

if (style == 0)
{
    if (state > 0)
        draw_sprite(image, imageFrame, _xview + 96, _yview + 16);
}
else if (style == 2)
{
    scrollDelta = 0;
    var _dispLine = false;
    var _scrollYrounded = floor(scrollY);
    
    for (var i = 0; i < scrollMax; i++)
    {
        _dispLine = false;
        
        if (!chunkDisp)
            _dispLine = true;
        else if ((_yview + _scrollYrounded + scrollDelta) < ((_yview + 216) - fontHeight))
            _dispLine = true;
        
        if (_dispLine)
        {
            if (scrollCentered)
                scrDrawTextCenteredPoint(strScroll[i], _xview + scrollX, _yview + _scrollYrounded + scrollDelta, 8);
            else
                draw_text(_xview + scrollX, _yview + _scrollYrounded + scrollDelta, strScroll[i]);
            
            scrollDelta += (fontHeight + 8);
        }
    }
}
else if (style == 3)
{
    if (state != 3)
    {
        for (var i = currText; i < (currText + textAdvance); i++)
            scrDrawTextCentered(strScroll[i], _xview + xShift, _yview + yShift + ((216 - (fontHeight * textAdvance)) / 2) + (fontHeight * (i - currText)), fontCustomWidth, 384);
    }
}

if (style == 0 || style == 2)
{
    if (skipCount > 60)
        draw_sprite(sDCutSkip, 3, (_xview + 384) - 32, (_yview + 216) - 8);
    else if (skipCount > 40)
        draw_sprite(sDCutSkip, 2, (_xview + 384) - 32, (_yview + 216) - 8);
    else if (skipCount > 20)
        draw_sprite(sDCutSkip, 1, (_xview + 384) - 32, (_yview + 216) - 8);
    else if (skipCount > 10)
        draw_sprite(sDCutSkip, 0, (_xview + 384) - 32, (_yview + 216) - 8);
}

scrSetFont(global.fontDefault);
