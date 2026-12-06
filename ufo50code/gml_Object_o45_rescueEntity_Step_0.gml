var _turn_ok = true;
var RESCUE = o45_rescueController;

if (instance_exists(oFxDummy) || instance_exists(oFX_TimedSprite))
    _turn_ok = false;

if (_turn_ok)
{
    with (o45_rescueEntity)
    {
        if (interp < 1)
        {
            _turn_ok = false;
            break;
        }
    }
}

if (type == UnknownEnum.Value_2 && interp == 1)
{
    scr45_RescuePlayerStep(_turn_ok);
}
else if (type == UnknownEnum.Value_8)
{
    xoffset = lerp((xstart - x) * 16, 0, clamp(interp, 0, 1));
    yoffset = lerp((ystart - y) * 16, 4, clamp(interp, 0, 1)) + lengthdir_y(32, 180 * clamp(interp, 0, 1));
    interp = min(interp + 0.05, 1);
    
    if (hp <= 0 && interp == 1 && _turn_ok)
    {
        with (o45__Game)
            scrSfx(soundExplosionTiny, 70, false, false);
        
        with (o45_rescueEntity)
        {
            if (abs(x - other.x) < 2 && abs(y - other.y) < 2)
            {
                if (type == UnknownEnum.Value_6 && image_index == image_index_default)
                {
                }
                else
                {
                    if (type == UnknownEnum.Value_2)
                        hp = max(hp - 2, 0);
                    else
                        hp = max(hp - 5, 0);
                    
                    xoffset = (x - other.x) * 4;
                    yoffset = (y - other.y) * 4;
                }
            }
        }
        
        for (var i = 0; i < 9; i++)
        {
            with (instance_create(camera_get_view_x(view_get_camera(0)) + (o45_rescueController.TILE_XOFFSET * TILE_SIZE) + 8 + (((x - 1) + (i % 3)) * 16), camera_get_view_y(view_get_camera(0)) + 8 + (((y - 1) + (i div 3)) * 16), oFX_Delay))
            {
                sprite_index = sFX_ExplosionSmall;
                image_speed = 0.3;
                depth = -99;
                alarm[0] = 1 + (i * 2);
            }
        }
        
        instance_destroy();
    }
}
else if (type == UnknownEnum.Value_9 && hp > 0)
{
    xoffset = lerp((xstart - x) * 16, 0, clamp(interp, 0, 1));
    yoffset = lerp((ystart - y) * 16, lengthdir_y(2 * (asleep == 0), current_time * 0.2) - (2 * (asleep == 0)), clamp(interp, 0, 1)) + lengthdir_y(32, 180 * clamp(interp, 0, 1));
    interp = min(interp + 0.03, 1);
}
else if (type == UnknownEnum.Value_1)
{
    interp = 1;
    asleep = 0;
}
else if (hp <= 0 && interp == 1)
{
    if (type == UnknownEnum.Value_0)
    {
        o45__Game.state = -99;
        o45__Game.miscCount = 160;
    }
    
    if (xoffset == 0 && yoffset == 0)
        xoffset = scrChoose(-1, 1);
    
    image_index = RESCUE.SPRITE_RESCUE_SLAIN + (floor(abs(xoffset + yoffset) div 2) % 2);
    type = UnknownEnum.Value_11;
    xoffset += (sign(xoffset) * 0.5);
    yoffset += (sign(yoffset) * 0.5);
    
    if (abs(xoffset) > 12 || abs(yoffset) > 12)
        instance_destroy();
}
else if (interp < 1)
{
    xoffset = lerp((xstart - x) * 16, 0, clamp(interp, 0, 1));
    yoffset = lerp((ystart - y) * 16, 0, clamp(interp, 0, 1));
    interp = min(interp + 0.2, 1);
}
else
{
    xoffset = round(xoffset - sign(xoffset));
    yoffset = round(yoffset - sign(yoffset));
}

blinkCount = max(blinkCount - 1, 0);

if (hprev != hp)
    blinkCount = 30;

hprev = hp;
specialFrame += 1;

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_6 = 6,
    Value_8 = 8,
    Value_9,
    Value_11 = 11
}
