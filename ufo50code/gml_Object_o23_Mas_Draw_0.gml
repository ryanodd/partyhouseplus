var _currHole = stageSequence[global.g23_currStage];
var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

if (blackout)
{
    draw_clear_alpha(c_black, 1);
    exit;
}

if (state == STATE_CHARACTER_SELECT)
{
    var _golferCount = 5;
    var _xPortrait = _xview + 40;
    var _yPortrait = _yview + 64;
    var _imgOffset = 0;
    
    if (specialGolfers)
    {
        _golferCount = 2;
        _xPortrait = _xview + 136;
        _imgOffset = 10;
    }
    
    draw_sprite(s23_SelectGolfer, 0, _xview + 112, _yview + 16);
    
    if (specialGolfers)
        _golferCount = 2;
    
    for (var i = 0; i < _golferCount; i++)
    {
        var _img = (i * 2) + _imgOffset;
        
        if (!(navi[0] == i || navi[1] == i))
            _img++;
        
        draw_sprite(s23_Portrait, _img, _xPortrait + (64 * i), _yPortrait);
    }
    
    for (var i = 0; i < global.numPlayers; i++)
    {
        if (!(selection[i] && (tFlash % 3) > 1))
            draw_sprite(s23_Navi, i, _xPortrait + (navi[i] * 64), _yPortrait - 16);
        
        if (!specialGolfers)
            draw_sprite(s23_GolferNames, navi[i], _xPortrait + (navi[i] * 64), _yPortrait + 120);
        else
            draw_sprite(s23_GolferNames, navi[i] + 5, _xPortrait + (navi[i] * 64), _yPortrait + 120);
    }
    
    exit;
}

var _xHud = _xview;
var _yHud = _yview + 160;
var _playerNum = 0;
var _currGolfer = 0;
var _strokeCount = 0;
var _goalDistance = 0;
var _inHole = false;
var _dunkImg = 1;
draw_sprite(s23_HUD, 0, _xHud, _yHud);

if (drawPlayerStats)
{
    with (o23_Ball)
    {
        if (!myTurn)
            continue;
        
        _playerNum = num;
        _currGolfer = global.g23_playerGolfer[num];
        _strokeCount = shotCount % 64;
        _goalDistance = goalDist;
        _inHole = inHole;
        
        if (dunkReady)
            _dunkImg = 0;
    }
    
    var _strPlayer = "player2";
    
    if (_playerNum == 0)
        _strPlayer = "player1";
    
    var _strStrokeCount = string_format(_strokeCount, 2, 0);
    _strStrokeCount = string_replace_all(_strStrokeCount, " ", "0");
    var _strPar = string_format(holePar[stageSequence[global.g23_currStage]], 2, 0);
    _strPar = string_replace_all(_strPar, " ", "0");
    var _strDistance = scrString("goal");
    
    if (!_inHole)
    {
        _strDistance = string_format(_goalDistance, 4, 0);
        _strDistance = string_replace_all(_strDistance, " ", "0");
    }
    
    draw_set_color(golferColor[_currGolfer]);
    scrStringDraw(_xHud + 32, _yHud, _strPlayer);
    draw_set_color(c_white);
    draw_text(_xHud + 16, _yHud + 16, scrString("currStroke"));
    draw_text(_xHud + 72, _yHud + 16, _strStrokeCount);
    draw_text(_xHud + 16, _yHud + 24, scrString("holePar"));
    draw_text(_xHud + 72, _yHud + 24, _strPar);
    scrStringDraw(_xHud + 16, _yHud + 40, "distance_abbreviation");
    draw_text(_xHud + 56, _yHud + 40, _strDistance);
}

draw_sprite(s23_DunkButton, _dunkImg, _xHud + 324, _yHud + 8);

if (state == STATE_STAGE_INTRO)
{
    draw_sprite(s23_DunkButton, 1, _xview + 324, _yview + 168);
    
    if (tFlash > 3)
    {
        draw_sprite_ext(s23_StartPoint, 0, xSpawn - 10, ySpawn - 10, 1, 1, 0, c_white, 1);
        draw_sprite_ext(s23_StartPoint, 0, xSpawn + 10, ySpawn - 10, -1, 1, 0, c_white, 1);
        draw_sprite_ext(s23_StartPoint, 0, xSpawn - 10, ySpawn + 10, 1, -1, 0, c_white, 1);
        draw_sprite_ext(s23_StartPoint, 0, xSpawn + 10, ySpawn + 10, -1, -1, 0, c_white, 1);
    }
}

if (state == STATE_RESULTS)
{
    if (global.canDoShaders)
    {
        draw_set_alpha(0.5);
        draw_rectangle_color(_xview, _yview, _xview + 384, _yview + 216, c_black, c_black, c_black, c_black, 0);
        draw_set_alpha(1);
    }
    
    var xs = _xview + 104;
    var ys = _yview + 16;
    draw_sprite_part(s23_Scoretable, 0, 0, 0, 88, 176, xs - (tableSpread * 8), ys);
    draw_sprite_part(s23_Scoretable, 0, 88, 0, 88, 176, xs + 88 + (tableSpread * 8), ys);
    
    if (subState == 1)
    {
        var _stageNumber = string_format(global.g23_currStage + 1, 2, 0);
        _stageNumber = string_replace_all(_stageNumber, " ", "0");
        _stageNumber = scrStringVal("stage", _stageNumber);
        var _stageName = string(holeName[_currHole]);
        _stageName = "-" + _stageName + "-";
        draw_text(xs + 24, ys + 8, _stageNumber);
        draw_text(xs + 24, ys + 16, _stageName);
    }
    else if (subState >= 2)
    {
        if (global.g23_currStage < 17)
            scrStringDrawCE(xs + 88, ys + 8, "levelResults", 4);
        else
            scrStringDrawCE(xs + 88, ys + 8, "finalResults", 4);
    }
    
    if (subState >= 1)
    {
        var rrank = 1;
        
        for (var i = 0; i < tableList; i++)
        {
            var _contestant = ds_grid_get(dsScore, ST_CONTESTANT_ID, i);
            var _name = ds_grid_get(dsScore, ST_NAME, i);
            var ccol = 16777215;
            
            if ((textFlash % 4) < 2)
            {
                if (_contestant == 0)
                    ccol = golferColor[global.g23_playerGolfer[0]];
                else if (_contestant == 1 && global.numPlayers == 2)
                    ccol = golferColor[global.g23_playerGolfer[1]];
            }
            
            draw_set_color(ccol);
            draw_sprite(s23_Mugshots, mugshot[_contestant], xs + 8, ys + 40 + (16 * i));
            
            if (i > 0)
            {
                if (round(ds_grid_get(dsScore, ST_SCORE, i - 1)) < round(ds_grid_get(dsScore, ST_SCORE, i)))
                    rrank++;
            }
            
            draw_text(xs + 24, ys + 48 + (16 * i), string(rrank) + ".");
            
            if (subState == 4)
            {
                var blink = false;
                
                if (_contestant == 0 || (_contestant == 1 && global.numPlayers == 2))
                {
                    if (tFlash < 60 && (tFlash % 10) < 5)
                        blink = true;
                }
                
                var _img = 2;
                
                if (i < rankPre[_contestant])
                {
                    if (!blink)
                        _img = 0;
                    
                    draw_sprite(s23_RankChange, _img, xs + 32, ys + 48 + (16 * i));
                }
                else if (i > rankPre[_contestant])
                {
                    if (!blink)
                        _img = 1;
                    
                    draw_sprite(s23_RankChange, _img, xs + 32, ys + 48 + (16 * i));
                }
            }
            
            draw_text(xs + 40, ys + 48 + (16 * i), _name);
            var _score = round(ds_grid_get(dsScore, ST_SCORE_BUFFER, i));
            
            if (subState == 2 || subState == 3)
            {
                var pcol = ccol;
                
                if (subState == 3)
                    draw_set_color(global.palette[29]);
                
                if (_score != 0)
                {
                    var _str = "+";
                    
                    if (_score < 0)
                        _str = "-";
                    
                    draw_text((xs + 112) - 8, ys + 48 + (16 * i), _str);
                }
                
                _strScore = string_format(abs(_score), 2, 0);
                _strScore = string_replace_all(_strScore, " ", "0");
                draw_text(xs + 112, ys + 48 + (16 * i), _strScore);
                
                if (subState == 3)
                    draw_set_color(pcol);
            }
            
            _score = round(ds_grid_get(dsScore, ST_SCORE, i));
            
            if (_score != 0)
            {
                var _str = "+";
                
                if (_score < 0)
                    _str = "-";
                
                draw_text((xs + 144) - 8, ys + 48 + (16 * i), _str);
            }
            
            var _strScore = string_format(abs(_score), 2, 0);
            _strScore = string_replace_all(_strScore, " ", "0");
            draw_text(xs + 144, ys + 48 + (16 * i), _strScore);
            draw_set_color(c_white);
        }
        
        if (global.g23_currStage == 17 && subState >= 2)
        {
            draw_sprite(s23_StarFrame, floor(tStars / 20), xs, ys);
            
            if (subState == 5)
            {
                var _bestX = _xview + 32;
                var _bestY = (_yview + 216) - 24;
                var _strBest = string_format(abs(global.g23_bestScore), 2, 0);
                _strBest = string_replace_all(_strBest, " ", "0");
                
                if (global.g23_bestScore > 0)
                    _strBest = "+" + _strBest;
                else if (global.g23_bestScore < 0)
                    _strBest = "-" + _strBest;
                
                draw_sprite(s23_ScoretableBest, 0, _bestX - 24, _bestY - 8);
                draw_text(_bestX - 16, _bestY - 16, scrString("best"));
                draw_text(_bestX - 16, _bestY, _strBest);
            }
        }
        
        if (subState == 5)
        {
            for (var i = 0; i < 3; i++)
                draw_sprite(s23_Trophy, i, xs + 24, ys + 40 + (16 * i));
            
            if (step > 0)
            {
                var cb = 0;
                draw_rectangle_color(xs + 8, ys + 40, xs + 168, ys + 40 + (16 * step), cb, cb, cb, cb, 0);
            }
        }
    }
    
    exit;
}

if (state == STATE_WIN)
{
    draw_clear_alpha(c_black, 1);
    var _victor = global.g23_playerGolfer[winnerPlayer];
    var _x = _xview + 168;
    var _y = _yview + 48;
    var _img = 0;
    var _i = current_time div 120;
    
    if (endingType == 1 && (_i % 18) <= 6)
        _img = _i % 6;
    
    draw_sprite(s23_TrophyShining, _img, _x, _y);
    scrSetFont(global.fontDotMatrix);
    scrStringDrawCenter("congrats", _xview, _yview + 16, 20, 384);
    scrSetFont(global.fontDefault);
    draw_sprite(s23_DMgrid, 0, _xview, _yview);
    draw_sprite(s23_DMgrid, 0, _xview + 160, _yview);
    draw_sprite(s23_DMgrid, 0, _xview + 320, _yview);
    var _color = 16777215;
    
    if (t < 300 || endingType == 1)
    {
        var _lerp = min(t / 32, 1);
        _lerp = scrQuantize(_lerp, 1/3);
        _color = merge_color(c_black, c_white, _lerp);
    }
    else
    {
        var _lerp = min((t - 300) / 30, 1);
        _lerp = scrQuantize(_lerp, 1/3);
        _color = merge_color(c_white, c_black, _lerp);
    }
    
    _x = _xview + 32;
    _y = (_yview + 88) - clamp(t, 0, 48);
    draw_sprite_ext(s23_DMfaces, _victor, _x, _y, 1, 1, 0, _color, 1);
    _y = (_y div 2) * 2;
    draw_sprite(s23_DMgrid, 0, _xview, _y);
    draw_sprite(s23_DMgrid, 0, _xview, _y + 32);
    _x = _xview + 64;
    _y = _yview + 104;
    draw_rectangle_color(_x, _y, _x + 96, _y + 48, c_black, c_black, c_black, c_black, 0);
    var _sprite = spriteGolfer[_victor];
    _img = floor(1.5 + lengthdir_x(1.5, current_time / 3));
    _x = _xview + 112 + lerp(1, -1, (((current_time / 3) + 180) % 720) < 360);
    _y = (_yview + 112) - abs(lengthdir_x(8 * (_victor == 6), current_time / 6));
    var _xface = lerp(-1, 1, (((current_time / 3) + 180) % 720) < 360);
    draw_sprite_ext(_sprite, _img, _x, _y, _xface, 1, 0, c_white, 1);
    var _c = 16777215;
    
    if (global.canDoShaders)
        _c = global.palette[30];
    
    var _k = 0;
    
    for (var i = 0; i < 5; i++)
    {
        if (i == _victor)
            continue;
        
        _sprite = spriteGolfer[i];
        _img = 0;
        
        if (t < 330)
            _img = ((t + (_k * 30)) / 30) % 2;
        
        _x = _xview + 232 + (32 * _k);
        _y = _yview + 112;
        draw_sprite_ext(_sprite, _img, _x, _y, 1, 1, 0, _c, 1);
        _k++;
    }
    
    var _xText = _xview + 40;
    var _yText = _yview + 160;
    var _string2 = "cherryWin";
    
    if (endingType == 0)
        _string2 = "goldWin";
    
    scrStringDrawWrap(_xText, _yText, "victory", 8, 300);
    scrStringDrawWrap(_xText, _yText + 16, _string2, 8, 304);
    exit;
}

if (state == STATE_GAME_OVER)
{
    draw_clear_alpha(c_black, 1);
    draw_sprite(s23_GameOver, 0, _xview + 160, _yview + 16);
    var _char1 = global.g23_playerGolfer[0];
    var _char2 = global.g23_playerGolfer[0];
    
    if (global.numPlayers == 2)
        _char2 = global.g23_playerGolfer[1];
    
    for (var i = 0; i < 5; i++)
    {
        var _x = floor((_xview + (96 * i) + (t % 96)) - 48);
        var _y = _yview + 84;
        var _yOff = lengthdir_y(2, t * 4);
        var _color = 16777215;
        
        if (global.canDoShaders)
            _color = global.palette[29];
        
        draw_sprite_ext(s23_Portrait, (_char1 * 2) + 1, _x, floor(_y + _yOff), 1, 1, 0, _color, 1);
        draw_sprite_ext(s23_Portrait, (_char2 * 2) + 1, _x, floor(_y - _yOff), -1, 1, 0, _color, 1);
    }
    
    exit;
}
