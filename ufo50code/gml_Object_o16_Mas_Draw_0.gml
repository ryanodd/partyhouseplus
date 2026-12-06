var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (blackScreen)
    draw_clear_alpha(c_black, 1);

if (state == 90)
{
    draw_sprite(s16_GameOver, 0, _xview + 112, _yview + 32);
    draw_sprite(s16_Pointer, 0, _xview + 120, _yview + 160 + (8 * menuSel));
    draw_text(_xview + 136, _yview + 160, strRetrySector);
    draw_text(_xview + 136, _yview + 168, strReturnToStation);
    exit;
}

if (state == 150)
{
    var _level = levelSelector[menuSel];
    var _levelName = lvName[_level];
    scrSetFont(global.fontTall);
    scrDrawTextCentered(_levelName, _xview + 192, _yview + 72, 8, 0);
    scrSetFont(global.fontDefault);
    exit;
}

if (state == 210)
{
    draw_sprite(s16_EndingFrame, 0, _xview + 88, _yview + 16);
    draw_sprite(s16_EndingFrame, 0, _xview + 288, _yview + 16);
    draw_sprite(s16_EndingFrame, 0, _xview + 88, _yview + 152);
    draw_sprite(s16_EndingFrame, 0, _xview + 288, _yview + 152);
    
    for (var i = 0; i < 24; i++)
    {
        draw_sprite(s16_EndingFrame, 1, _xview + 96 + (8 * i), _yview + 16);
        draw_sprite(s16_EndingFrame, 1, _xview + 96 + (8 * i), _yview + 152);
    }
    
    for (var i = 0; i < 16; i++)
    {
        draw_sprite(s16_EndingFrame, 2, _xview + 88, _yview + 24 + (8 * i));
        draw_sprite(s16_EndingFrame, 2, _xview + 288, _yview + 24 + (8 * i));
    }
    
    var currSprite = s16_EndingA;
    
    if (endType == 1)
        currSprite = s16_EndingB;
    
    var currImg = currPage * 2;
    
    if (imgFade == 1)
        currImg++;
    
    if (imgFade > 0)
        draw_sprite(currSprite, currImg, _xview + 96, _yview + 24);
    
    if (substate < 9)
    {
        scrDrawTextCenteredPoint(str[0], _xview + 192, _yview + 176, 8);
        scrDrawTextCenteredPoint(str[1], _xview + 192, _yview + 188, 8);
    }
    else
    {
        scrFillScreen(0);
    }
    
    exit;
}

var _drawCollectedCoffee = false;
var _drawLobbyHud = false;

with (o16_TankMove)
{
    if (coffeeCollect)
        _drawCollectedCoffee = true;
    
    if (active && !(warpTime > 0 && (warpTime % 4) > 1))
        _drawLobbyHud = true;
}

if (_drawCollectedCoffee)
    draw_sprite(s16_Coffee, 0, _xview + 8, _yview + 8);

if (_drawLobbyHud)
{
    if (hudMode == 1)
    {
        draw_sprite(s16_Capsule, 0, _xview + 8, _yview + 8);
        draw_text(_xview + 24, _yview + 16, strClear);
    }
    else if (hudMode == 2)
    {
        draw_sprite(s16_Capsule, 0, _xview + 8, _yview + 8);
        draw_sprite(s16_Coffee, 0, _xview + 8, _yview + 24);
        draw_text(_xview + 24, _yview + 16, strClear + "/" + string(LEVEL_COUNT));
        draw_text(_xview + 24, _yview + 32, strCoffee + "/" + string(COFFEE_COUNT));
    }
}

if (displaySectorInfo)
{
    var _col = 0;
    draw_rectangle_color(_xview, _yview + 176, _xview + 384, _yview + 192, _col, _col, _col, _col, 0);
    
    if (sectorClearStatus != UnknownEnum.Value_0)
    {
        if (sectorClearStatus == UnknownEnum.Value_2)
            draw_sprite(s16_Coffee, 0, _xview + 56, _yview + 176);
        
        draw_sprite(s16_Capsule, 0, _xview + 72, _yview + 176);
        draw_text(_xview + 112, _yview + 184, strTime);
    }
    
    draw_text(_xview + 96, _yview + 176, strDestination);
}

if (LEVEL_CLEAR_COUNT == LEVEL_COUNT && hudMode != 0)
    draw_sprite(s16_Trophy, 0, 496, 320);

enum UnknownEnum
{
    Value_0,
    Value_2 = 2
}
