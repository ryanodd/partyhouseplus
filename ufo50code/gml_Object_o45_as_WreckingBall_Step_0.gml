if (verify(o45__Game) && o45__Game.state != 1)
    exit;

visible = true;
x = xstart + (64 * swing_direction) + (lengthdir_x(208, swing_time) * swing_direction);
y = (ystart - 208) + abs(lengthdir_y(208, swing_time));
var _swing_okay = false;

with (o45__pAsimov)
{
    if (y <= other.ystart)
        _swing_okay = true;
}

if (_swing_okay || swing_active > 0)
{
    show = true;
    
    if (((swing_active < 45 || swing_active > 405) && (swing_active % 8) != 0) || ((swing_active < 90 || swing_active > 360) && (swing_active % 4) != 0))
        show = false;
    
    if (x < (o45__Game.areaX + 64) || x > ((o45__Game.areaX + o45__Game.areaWidth) - 64))
    {
        if (swing_active > 150 && swing_active < 270 && has_swung <= 1)
        {
            if (has_swung == 0)
            {
                with (instance_place(x, y, obj_floor))
                {
                    other.has_swung = 1;
                    
                    for (var _f = 0; _f < 8; _f++)
                    {
                        var _x = ((lerp(o45__Game.areaX, (o45__Game.areaX + o45__Game.areaWidth) - 64, other.swing_direction == 1) div 16) * 16) + ((_f % 4) * 16);
                        var _y = (((other.ystart div 16) * 16) + ((_f div 4) * 16)) - 16;
                        var _t = tile_add(bg45_CyberOwls, 16, 0, 16, 16, _x, _y, 900);
                    }
                }
            }
            
            swing_active -= 1;
            
            if ((swing_active % 2) == 0)
            {
                with (instance_create(x + scrIRandomRange(-16, 16), y + scrIRandomRange(-16, 16), oFX_Delay))
                {
                    createAni = 0.5;
                    createSpr = scrChoose(sFX_ExplosionBig, sFX_ExplosionSmall);
                    createSpd = 0;
                    createDir = scrIRandomRange(0, 180);
                    alarm[0] = scrIRandomRange(1, 4);
                }
            }
            
            if ((swing_active % 30) == 0)
            {
                with (o45__Game)
                    scrSfx(soundWallExplode, 70);
            }
        }
        else if (swing_active < 150)
        {
            show = false;
        }
    }
    
    swing_active += 2;
    swing_time = 90 + lengthdir_y(45, swing_active);
    
    if (swing_active > 450)
    {
        show = false;
        swing_active = 0;
        has_swung = 2;
    }
}

if (!_swing_okay && swing_active > 450)
{
    swing_time = 0;
    swing_active = 0;
    show = false;
    has_swung = 2;
}

if (x > (o45__Game.areaX + (o45__Game.areaWidth * 0.5)))
    swing_direction = 1;
else
    swing_direction = -1;
