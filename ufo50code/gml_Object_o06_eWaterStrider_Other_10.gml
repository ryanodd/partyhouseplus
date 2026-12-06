if (instance_exists(o06__Game))
    scrSfx(o06__Game.soundBonkWallHard[scrChoose(0, 1, 2)], 60);

if (abs(z - bumpedBy.z) > 8)
    exit;

var _foe = id;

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

scr06_SetMovement(UnknownEnum.Value_1, ballSpeed, point_direction(bumpedBy.x, bumpedBy.y, x, y), false);
playerCollide = false;

enum UnknownEnum
{
    Value_1 = 1
}
