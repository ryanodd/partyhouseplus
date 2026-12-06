var hole = instance_nearest(x, y, o06_HolePit);
var _foe = id;
var holeDist = 9999;

if (instance_exists(hole))
    holeDist = scrDistanceToObject(hole);

if (isHurt != 0 && holeDist < 24)
{
    instance_destroy();
    o06__Game.golfStrokes = approach(o06__Game.golfStrokes, o06__Game.golfStrokesMax, 1);
}
else if (abs(bumpedBy.z - z) < 16)
{
    if (isHurt == 1 || isHurt == 2)
    {
        scrSfx(sfx_damage03, 60);
        instance_create(x, y, oFX_WhiteBall);
        scr06_GainStrokes(3, true);
        instance_destroy();
    }
    else
    {
        scrSfx(sfx_bonk06, 60);
        playerCollide = false;
        
        if (bumpedBy.z >= 10 && bumpedBy.zVel < 0)
        {
            isHurt = 2;
            zVel = 5;
            myDir = point_direction(bumpedBy.x, bumpedBy.y, x, y);
            mySpd = 3;
        }
        else
        {
            latchOn = bumpedBy;
        }
        
        with (bumpedBy)
        {
            repeat (ballSpeed)
            {
                if (place_meeting(x, y, _foe))
                {
                    x += lengthdir_x(1, point_direction(_foe.x, _foe.y, x, y));
                    y += lengthdir_y(1, point_direction(_foe.x, _foe.y, x, y));
                }
                else
                {
                    break;
                }
            }
            
            scr06_SetMovement(UnknownEnum.Value_1, ballSpeed * 0.25, point_direction(_foe.x, _foe.y, x, y), false);
            zVel = 2;
        }
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
