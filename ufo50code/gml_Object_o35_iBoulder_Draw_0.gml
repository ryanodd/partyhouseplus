if (o35_Game.debugOn)
    draw_sprite(s35_MapDebug, 3, 8 + (ox * 4), 8 + (oy * 4));

var _n = si;
var _canSeeMe = false;

if (duration <= 0)
{
    instance_destroy();
    exit;
}

drawtime++;

if ((drawtime % 2) == 0 && duration <= 1)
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
            
            depth = 20 + (abs(oy - o35_Game.pY) * 10);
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
            
            depth = 20 + (abs(ox - o35_Game.pX) * 10);
        }
        
        break;
}

if (_canSeeMe)
    draw_sprite(s35_fpElement, _n, camera_get_view_x(view_get_camera(0)) + 192 + shake, camera_get_view_y(view_get_camera(0)) + 112);

if (abs(shake) > 0 && (drawtime % 2) == 1)
    shake = max(0, abs(shake) - 0.5) * sign(-shake);
