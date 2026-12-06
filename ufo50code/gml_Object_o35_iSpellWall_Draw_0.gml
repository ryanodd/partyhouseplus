var _gridLock = 8;
event_inherited();
var _posx;
_posx[0] = 0;
var _posy;
_posy[0] = 0;

if (abs(o35_Game.pX - ox) > 3 || abs(o35_Game.pY - oy) > 3)
    exit;

_gridLock = 1;

if (o35_Game.descending == 0 && o35_Game.isFlying == 0)
    _gridLock = 8;

y = ystart + (round((o35_Background.y - o35_Background.ystart) / _gridLock) * _gridLock);
var _x = 192;
var _y = round(y + 108);
var _prevRNG = scrGetRandomState();
randomize();
rng_seed(random(99999999));

if (o35_Game.gameState != UnknownEnum.Value_1 && o35_Game.gameState != UnknownEnum.Value_9)
{
    if (ox == (o35_Game.pX + lengthdir_x(1, o35_Game.pDir)) && oy == (o35_Game.pY + lengthdir_y(1, o35_Game.pDir)))
    {
        if (o35_Game.currentEnviron == 0)
            draw_rectangle_color(_x - 34, _y - 58, _x + 29, _y + 48, global.palette[27], global.palette[27], global.palette[27], global.palette[27], 0);
        
        var _col = global.palette[16];
        draw_set_alpha(0.5);
        draw_circle_color(_x, _y, 3, c_black, c_black, 0);
        
        for (var i = 1; i < (array_length(inputInstruct) + 1); i++)
        {
            _posx[i] = _posx[i - 1] + lengthdir_x(12, inputInstruct[i - 1]);
            _posy[i] = _posy[i - 1] + lengthdir_y(12, inputInstruct[i - 1]);
            draw_line_width_color(_x + _posx[i - 1], _y + _posy[i - 1], _x + _posx[i], _y + _posy[i], 2, c_black, c_black);
            draw_line_width_color(_x - _posx[i - 1], _y - _posy[i - 1], _x - _posx[i], _y - _posy[i], 2, c_black, c_black);
            draw_circle_color(_x + _posx[i], _y + _posy[i], 2, c_black, c_black, 0);
            draw_circle_color(_x - _posx[i], _y - _posy[i], 2, c_black, c_black, 0);
        }
        
        draw_set_alpha(1);
        
        if (o35_Game.currentEnviron == 0)
            _col = global.palette[16];
        
        if (o35_Game.currentEnviron == 1)
            _col = global.palette[20];
        
        if (o35_Game.currentEnviron == 2)
            _col = global.palette[24];
        
        draw_circle_color(_x, _y + 1, 3, _col, _col, 0);
        
        for (var i = 1; i < (array_length(inputInstruct) + 1); i++)
        {
            draw_line_width_color(_x + _posx[i - 1] + 1, _y + _posy[i - 1] + 1, _x + _posx[i] + 1, _y + _posy[i] + 1, 1, _col, _col);
            draw_line_width_color((_x - _posx[i - 1]) + 1, (_y - _posy[i - 1]) + 1, (_x - _posx[i]) + 1, (_y - _posy[i]) + 1, 1, _col, _col);
            draw_circle_color(_x + _posx[i], _y + _posy[i] + 1, 2, _col, _col, 0);
            draw_circle_color(_x - _posx[i], (_y - _posy[i]) + 1, 2, _col, _col, 0);
        }
        
        if (scrIRandom(100) <= 15)
        {
            with (scrFX(sFX_StarRotate, 0.3, scrIRandomRange(_x - 64, _x + 64), scrIRandomRange(_y - 48, _y + 48)))
            {
                depth = other.depth - 2;
                hspeed = lengthdir_x(0.4, point_direction(_x, _y, x, y));
                vspeed = lengthdir_y(0.4, point_direction(_x, _y, x, y));
                image_blend = global.palette[scrChoose(0, 8)];
            }
        }
    }
    else if (!scr35_TileCheckSolid(o35_Game.map[o35_Game.pX + lengthdir_x(1, o35_Game.pDir)][o35_Game.pY + lengthdir_y(1, o35_Game.pDir)]))
    {
        if (ox == (o35_Game.pX + lengthdir_x(2, o35_Game.pDir)) && oy == (o35_Game.pY + lengthdir_y(2, o35_Game.pDir)))
        {
            if (scrIRandom(100) <= 7)
            {
                with (scrFX(sFX_StarRotate, 0.4, scrIRandomRange(_x - 32, _x + 32), scrIRandomRange(_y - 32, _y + 32)))
                {
                    depth = other.depth - 2;
                    hspeed = lengthdir_x(0.2, point_direction(_x, _y, x, y));
                    vspeed = lengthdir_y(0.2, point_direction(_x, _y, x, y));
                    image_xscale = 0.6;
                    image_yscale = 0.6;
                    image_blend = global.palette[scrChoose(8, 16)];
                }
            }
            
            if (global.canDoShaders)
                draw_set_alpha(0.5);
            
            for (var i = 1; i < (array_length(inputInstruct) + 1); i++)
            {
                _posx[i] = _posx[i - 1] + lengthdir_x(6, inputInstruct[i - 1]);
                _posy[i] = _posy[i - 1] + lengthdir_y(6, inputInstruct[i - 1]);
                draw_line_width_color(_x + _posx[i - 1], _y + _posy[i - 1], _x + _posx[i], _y + _posy[i], 2, c_black, c_black);
                draw_line_width_color(_x - _posx[i - 1], _y - _posy[i - 1], _x - _posx[i], _y - _posy[i], 2, c_black, c_black);
            }
            
            draw_set_alpha(1);
        }
    }
    
    var _turn = scrChoose(90, -90);
    
    if (ox == (o35_Game.pX + lengthdir_x(1, o35_Game.pDir + _turn)) && oy == (o35_Game.pY + lengthdir_y(1, o35_Game.pDir + _turn)) && scrIRandom(100) <= 10)
    {
        with (scrFX(sFX_StarRotate, 0.4, scrIRandomRange(_x - 32, _x + 32) - _turn, scrIRandomRange(_y - 64, _y + 64)))
        {
            depth = other.depth - 2;
            hspeed = _turn / 270;
            image_blend = global.palette[scrChoose(0, 8)];
        }
    }
    
    if (ox == (o35_Game.pX + lengthdir_x(1, o35_Game.pDir) + lengthdir_x(1, o35_Game.pDir + _turn)) && oy == (o35_Game.pY + lengthdir_y(1, o35_Game.pDir) + lengthdir_y(1, o35_Game.pDir + _turn)) && scrIRandom(100) <= 10)
    {
        with (scrFX(sFX_StarRotate, 0.4, scrIRandomRange(_x - 32, _x + 32) - (_turn / 2), scrIRandomRange(_y - 32, _y + 32)))
        {
            depth = other.depth - 2;
            hspeed = _turn / 270;
            image_xscale = 0.75;
            image_yscale = 0.75;
            image_blend = global.palette[scrChoose(0, 8)];
        }
    }
}

random_set_seed(_prevRNG[0]);
global.rng_state_1 = _prevRNG[1];
global.rng_state_2 = _prevRNG[2];

enum UnknownEnum
{
    Value_1 = 1,
    Value_9 = 9
}
