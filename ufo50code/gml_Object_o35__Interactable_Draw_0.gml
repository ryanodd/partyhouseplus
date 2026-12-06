y = ystart + ((134 + o35_Background.y) - o35_Background.ystart);
var _n = si;
var _canSeeMe = false;

if (instance_exists(o35__Enemy))
    exit;

switch (o35_Game.pDir % 360)
{
    case 90:
    case 270:
        if (ox == o35_Game.pX && (oy == o35_Game.pY || (abs(oy - o35_Game.pY) <= visRangeMax && sign(oy - o35_Game.pY) == lengthdir_y(1, o35_Game.pDir))))
        {
            _canSeeMe = true;
            _n += (sirange - clamp(abs(oy - o35_Game.pY) - visRangeMin, 0, sirange));
            var _wallCheck = abs(oy - o35_Game.pY);
            
            repeat (_wallCheck)
            {
                var _tile = o35_Game.map[o35_Game.pX][o35_Game.pY + lengthdir_y(_wallCheck, o35_Game.pDir)];
                
                if (_tile == "1" || _tile == "%" || _tile == "4" || _tile == "7" || _tile == "T" || _tile == "t")
                {
                    _canSeeMe = false;
                    break;
                }
                
                _wallCheck--;
            }
        }
        
        break;
    
    case 0:
    case 180:
        if (oy == o35_Game.pY && (ox == o35_Game.pX || (abs(ox - o35_Game.pX) <= visRangeMax && sign(ox - o35_Game.pX) == lengthdir_x(1, o35_Game.pDir))))
        {
            _canSeeMe = true;
            _n += (sirange - clamp(abs(ox - o35_Game.pX) - visRangeMin, 0, sirange));
            var _wallCheck = abs(ox - o35_Game.pX);
            
            repeat (_wallCheck)
            {
                var _tile = o35_Game.map[o35_Game.pX + lengthdir_x(_wallCheck, o35_Game.pDir)][o35_Game.pY];
                
                if (_tile == "1" || _tile == "%" || _tile == "4" || _tile == "7" || _tile == "T" || _tile == "t")
                {
                    _canSeeMe = false;
                    break;
                }
                
                _wallCheck--;
            }
        }
        
        break;
}

if (si != -1 && _canSeeMe)
{
    var _col = 16777215;
    var _alp = 1;
    
    if (global.canDoShaders)
    {
        with (o35__EnemyMap)
        {
            if (mx == other.ox && my == other.oy)
            {
                if (o35_Game.currentEnviron == 0)
                    _col = global.palette[1];
                
                if (o35_Game.currentEnviron == 1)
                    _col = global.palette[20];
                
                if (o35_Game.currentEnviron == 2)
                    _col = global.palette[31];
            }
        }
        
        with (o35_iIceBlock)
        {
            if (ox == other.ox && oy == other.oy)
            {
                _alp = 0.3;
                _col = global.palette[21];
            }
        }
    }
    
    draw_sprite_ext(s35_fpElement, _n, 192, y, image_xscale, 1, 0, _col, _alp);
}

if (o35_Game.debugOn)
    debugSeen = _canSeeMe;
