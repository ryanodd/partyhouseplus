y = ystart + ((108 + o35_Background.y) - o35_Background.ystart);

if (mobMove == 4)
{
    if (abs(angle_difference(moveDir * 90, o35_Game.pDir)) == 0)
    {
        si = 93;
    }
    else if (angle_difference(moveDir * 90, o35_Game.pDir) == 90)
    {
        si = 90;
        image_xscale = -1;
    }
    else if (abs(angle_difference(moveDir * 90, o35_Game.pDir)) == 180)
    {
        si = 87;
    }
    else if (angle_difference(moveDir * 90, o35_Game.pDir) == -90)
    {
        si = 90;
        image_xscale = 1;
    }
}

var _n = si;
var _canSeeMe = false;

if (instance_exists(o35_Player))
    exit;

switch (o35_Game.pDir)
{
    case 90:
    case 270:
        if (mx == o35_Game.pX && abs(my - o35_Game.pY) <= visRangeMax && sign(my - o35_Game.pY) == lengthdir_y(1, o35_Game.pDir))
        {
            _canSeeMe = true;
            _n += (sirange - clamp(abs(my - o35_Game.pY) - visRangeMin, 0, sirange));
            var _wallCheck = abs(my - o35_Game.pY);
            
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
        if (my == o35_Game.pY && abs(mx - o35_Game.pX) <= visRangeMax && sign(mx - o35_Game.pX) == lengthdir_x(1, o35_Game.pDir))
        {
            _canSeeMe = true;
            _n += (sirange - clamp(abs(mx - o35_Game.pX) - visRangeMin, 0, sirange));
            var _wallCheck = abs(mx - o35_Game.pX);
            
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

if (_canSeeMe)
{
    var _col = 16777215;
    
    if (mapStunned)
    {
        if (global.canDoShaders)
            _col = global.palette[1];
    }
    
    draw_sprite_ext(s35_fpElement, _n, camera_get_view_x(view_get_camera(0)) + 192, y, image_xscale, 1, 0, _col, 1);
    seen = true;
}
