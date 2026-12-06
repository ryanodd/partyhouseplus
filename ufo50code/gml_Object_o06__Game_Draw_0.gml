if (global.g06_inCutscene)
    exit;

if (tGameOver > 300 || (alarm[0] > 0 && alarm[0] < 120))
{
    draw_clear(c_black);
    exit;
}

var viewx = camera_get_view_x(view_get_camera(0));
var viewy = camera_get_view_y(view_get_camera(0));
var clubflash = 0;
var _statetext = "";

with (o06_zPlayer)
{
    if ((state == UnknownEnum.Value_6 || state == UnknownEnum.Value_5) && miscCount <= 40)
    {
        for (var _xx = 0; _xx < 384; _xx += 32)
        {
            for (var _yy = 0; _yy < 216; _yy += 32)
            {
                var _frame = ((((miscCount - (_yy / 32)) / 10) * 5) + (_xx / 64)) - 5;
                
                if (_frame <= 5)
                    draw_sprite(sFadeInDiamond, clamp(_frame, 0, 5), viewx + _xx, viewy + _yy);
            }
        }
    }
    
    if (state == UnknownEnum.Value_7 && miscCount <= 50)
    {
        for (var _xx = 0; _xx < 384; _xx += 32)
        {
            for (var _yy = 0; _yy < 216; _yy += 32)
            {
                var _frame = (((1 - ((miscCount - (_yy / 32)) / 10)) * 5) - (_xx / 64)) + 5;
                
                if (_frame <= 5)
                    draw_sprite(sFadeInDiamond, clamp(_frame, 0, 5), viewx + _xx, viewy + _yy);
            }
        }
    }
}

draw_sprite(s06_UISides, 1, (viewx + 384) - 48, viewy);
draw_sprite(s06_UISides, 0, viewx, viewy);
draw_set_halign(fa_center);
scrSetFont(global.fontTall);

if (golfStrokes == golfStrokesMax)
    draw_set_color(global.palette[12]);
else if (golfStrokes <= 5)
    draw_set_color(global.palette[9]);

draw_text(viewx + 24, viewy + 32, string(golfStrokes));
draw_set_color(global.palette[0]);

with (o06_ParBot)
{
    if (active && destroyed == 0)
    {
        draw_sprite(s06_UICountBubble, 0, (viewx + 384) - 32, viewy + 4);
        draw_text((viewx + 384) - 24, viewy + 8, parCount);
        other.portraitFrame = 3;
    }
}

with (o06_eMosquito)
{
    if (latchOn != -4)
    {
        draw_sprite(s06_UICountBubble, 1, (viewx + 384) - 32, viewy + 4);
        draw_text((viewx + 384) - 24, viewy + 8, latchCount);
        other.portraitFrame = 5;
        clubflash = 2;
    }
}

with (o06_bCyberGopher)
{
    if (state == 2)
    {
        if (!global.textboxExists)
        {
            if (myTurn == 0)
            {
                draw_sprite(s06_UICountBubble, 0, (viewx + 384) - 32, viewy + 4);
                draw_text((viewx + 384) - 24, viewy + 8, myPar);
            }
            
            if (myTurn == 2)
            {
                draw_sprite(s06_UICountBubble, 0, (viewx + 384) - 32, viewy + 4);
                draw_text((viewx + 384) - 24, viewy + 8, clamp(round(7 - (hp / 2)) - shots_fired, 0, round(7 - (hp / 2)) - 1));
            }
        }
        
        other.portraitFrame = 4;
    }
}

scrSetFont(global.fontDefault);
draw_text(viewx + 24, viewy + 52, string(golfStrokesMax));

if (global.g06_freeLook)
{
    _statetext = str_ui_look;
    var _xCheck = viewx + 192 + o06_zPlayer.scrollXoff;
    var _yCheck = viewy + 108 + o06_zPlayer.scrollYoff;
    var _xslope = 0;
    var _yslope = 0;
    
    if (instance_position(_xCheck, _yCheck, o06__Wall))
    {
        draw_sprite(s06_UISlopeArrows, 11, _xCheck - 8, _yCheck - 8);
    }
    else if (instance_position(_xCheck, _yCheck, o06_SandTrap) && !instance_position(_xCheck, _yCheck, o06__Slope))
    {
        draw_sprite(s06_UISlopeArrows, 9, _xCheck - 8, _yCheck - 8);
    }
    else if (instance_position(_xCheck, _yCheck, o06_Water) || instance_position(_xCheck, _yCheck, o06_WaterDroplet))
    {
        draw_sprite(s06_UISlopeArrows, 10, _xCheck - 8, _yCheck - 8);
    }
    else if (!instance_position(_xCheck, _yCheck, o06_Bridge))
    {
        if (instance_position(_xCheck, _yCheck, o06__Slope))
        {
            for (var i = 0; i < 9; i++)
            {
                var _xx = (i % 3) - 1;
                var _yy = (i div 3) - 1;
                var _xxx = 0;
                var _yyy = 0;
                
                if (position_meeting(_xCheck + (_xx * 8), _yCheck + (_yy * 8), o06_SlopeLeft))
                {
                    _xslope -= 1;
                    _xxx -= 1;
                }
                
                if (position_meeting(_xCheck + (_xx * 8), _yCheck + (_yy * 8), o06_SlopeRight))
                {
                    _xslope += 1;
                    _xxx += 1;
                }
                
                if (position_meeting(_xCheck + (_xx * 8), _yCheck + (_yy * 8), o06_SlopeUp))
                {
                    _yslope -= 1;
                    _yyy -= 1;
                }
                
                if (position_meeting(_xCheck + (_xx * 8), _yCheck + (_yy * 8), o06_SlopeDown))
                {
                    _yslope += 1;
                    _yyy += 1;
                }
                
                var _cornerSlope = scr06_GetSlopeCorner(_xCheck + (_xx * 8), _yCheck + (_yy * 8));
                
                if (!is_undefined(_cornerSlope))
                {
                    _xslope += _cornerSlope[0];
                    _yslope += _cornerSlope[1];
                }
            }
        }
        
        if (_xslope == 0 && _yslope == 0)
            draw_sprite(s06_UISlopeArrows, 8, _xCheck - 8, _yCheck - 8);
        else
            draw_sprite(s06_UISlopeArrows, round(point_direction(0, 0, _xslope, _yslope) / 45) % 8, _xCheck - 8, _yCheck - 8);
    }
}
else if (position_meeting(o06_zPlayer.x, o06_zPlayer.y, o06_SafeZone) && o06_zPlayer.state == UnknownEnum.Value_0)
{
    _statetext = str_ui_safe;
    
    if (clubflash == 0)
        clubflash = 1;
}
else if ((!o06_zPlayer.isMoving && position_meeting(o06_zPlayer.x, o06_zPlayer.y, o06_Hole)) || (!o06_zPlayer.isMoving && !golfSandRoll && position_meeting(o06_zPlayer.x, o06_zPlayer.y, o06_SandTrap)))
{
    if (position_meeting(o06_zPlayer.x, o06_zPlayer.y, o06_Hole))
    {
        var _hole = instance_position(o06_zPlayer.x, o06_zPlayer.y, o06_Hole);
        
        if (!_hole.active || !_hole.warp)
            _statetext = str_ui_launch;
        
        if (clubflash == 0)
            clubflash = 1;
    }
    
    if (instance_position(o06_zPlayer.x, o06_zPlayer.y, o06_SandTrap))
        _statetext = str_ui_launch;
}

if (golfStrokes <= 5)
    clubflash = 2;

if (clubflash == 1)
    draw_sprite(s06_UIClub, (current_time / 1000) % 2, viewx + 16, viewy);
else if (clubflash == 2)
    draw_sprite(s06_UIClub, 3 + ((current_time / 1000) % 2), viewx + 16, viewy);
else
    draw_sprite(s06_UIClub, clamp(4 - (1 + (2 * (golfStrokes / min(20, golfStrokesMax)))), 0, 4), viewx + 16, viewy);

if (portraitFrame != -1)
    draw_sprite(s06_UIPortraits, portraitFrame, (viewx + 384) - 40, viewy + 32);

var pY = 1;

if (golfSandRoll)
{
    draw_sprite(s06_pSand, 0, viewx + 24, viewy + 88 + pY);
    
    if (o06_zPlayer.sandJumped)
        draw_set_color(global.palette[23]);
    else if (o06_zPlayer.terrainSand && o06_zPlayer.ballSpeed > 0.5 && o06_zPlayer.z == 0 && o06_zPlayer.zVel == 0)
        draw_set_color(global.palette[0]);
    else
        draw_set_color(global.palette[16]);
    
    scrDrawTextInput(viewx + 32, viewy + 88 + pY, "[2]", 0, 0, 0);
    draw_set_color(c_white);
}

if (golfBrake)
{
    if (o06_zPlayer.brakeCount == 0)
        draw_sprite(s06_pBrake, 0, viewx + 24, viewy + 88 + 32 + pY);
    else if (o06_zPlayer.brakeCount == o06_zPlayer.brakeCountMax)
        draw_sprite(s06_pBrake, (current_time / 100) % 2, viewx + 24, viewy + 88 + 32 + pY);
    else
        draw_sprite(s06_pBrake, 1, viewx + 24, viewy + 88 + 32 + pY);
    
    if (o06_zPlayer.brakeCount == o06_zPlayer.brakeCountMax)
        draw_set_color(global.palette[23]);
    else if (o06_zPlayer.isMoving && !position_meeting(o06_zPlayer.x, o06_zPlayer.y + 6, o06_Water))
        draw_set_color(global.palette[0]);
    else
        draw_set_color(global.palette[16]);
    
    scrDrawTextInput(viewx + 32, viewy + 88 + 32 + pY, "[1]", 0, 0, 0);
    draw_set_color(c_white);
}

if (golfBuster)
    draw_sprite(s06_pBuster, 0, viewx + 24, viewy + 88 + 64 + pY);

if (golfWaterRoll)
    draw_sprite(s06_pWater, 0, viewx + 24, viewy + 88 + 96 + pY);

pY = 0;

if (tee1)
{
    draw_sprite(s06_pTee, 0, (viewx + 384) - 23, viewy + 88 + pY);
    pY += 32;
}

if (tee2)
{
    draw_sprite(s06_pTee, 1, (viewx + 384) - 23, viewy + 88 + pY);
    pY += 32;
}

if (tee3)
{
    draw_sprite(s06_pTee, 2, (viewx + 384) - 23, viewy + 88 + pY);
    pY += 32;
}

if (tee4)
{
    draw_sprite(s06_pTee, 3, (viewx + 384) - 23, viewy + 88 + pY);
    pY += 32;
}

if (global.textboxExists)
    exit;

portraitFrame = -1;

if (zoneCount > 0 && is_string(currentZone))
{
    var _yoff = clamp(round(lengthdir_y(32, 180 * (zoneCount / zoneCountMax)) / 8) * 8, -16, 0);
    var _name = str_current_zone;
    var _sw = (round(string_length(_name) / 4) * 2) + 1;
    draw_sprite(s06_UIPlaceNameBacking, 0, (viewx + 192) - (_sw * 8) - 8, viewy + 216 + _yoff);
    draw_sprite_ext(s06_UIPlaceNameBacking, 1, ((viewx + 192) - (_sw * 8)) + 8, viewy + 216 + _yoff, _sw, 1, 0, c_white, 1);
    draw_sprite(s06_UIPlaceNameBacking, 2, (viewx + 192 + (_sw * 8)) - 8, viewy + 216 + _yoff);
    
    if (_yoff == -16)
        draw_text(viewx + 192, viewy + 216 + (_yoff + 6), _name);
}
else if (_statetext != "" && (o06_zPlayer.miscCount == 0 || _statetext == str_ui_safe))
{
    var _yoff = -16;
    var _name = _statetext;
    var _sw = (round(string_length(_name) / 4) * 2) + 1;
    draw_sprite(s06_UIPlaceNameBacking, 0, (viewx + 192) - (_sw * 8) - 8, viewy + 216 + _yoff);
    draw_sprite_ext(s06_UIPlaceNameBacking, 1, ((viewx + 192) - (_sw * 8)) + 8, viewy + 216 + _yoff, _sw, 1, 0, c_white, 1);
    draw_sprite(s06_UIPlaceNameBacking, 2, (viewx + 192 + (_sw * 8)) - 8, viewy + 216 + _yoff);
    
    if (_yoff == -16)
        draw_text(viewx + 192, viewy + 216 + (_yoff + 6), _name);
}

draw_set_halign(fa_left);

if (global.g06_game_state == UnknownEnum.Value_m99)
{
    scrSetFont(global.fontTall);
    scrDrawTextCentered(str_game_over, viewx, (viewy + 108) - 8, 8, 384);
    scrSetFont(global.fontDefault);
}

enum UnknownEnum
{
    Value_m99 = -99,
    Value_0 = 0,
    Value_5 = 5,
    Value_6,
    Value_7
}
