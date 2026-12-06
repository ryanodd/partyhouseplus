var _n = si;
var _canSeeMe = false;

if (instance_exists(o35__Enemy))
    exit;

switch (o35_Game.pDir)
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
            
            depth = 26 + (abs(oy - o35_Game.pY) * 10);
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
            
            depth = 26 + (abs(ox - o35_Game.pX) * 10);
        }
        
        break;
}

if (si != -1 && _canSeeMe)
    draw_sprite(s35_iLavaBoat, _n, 192, y);
