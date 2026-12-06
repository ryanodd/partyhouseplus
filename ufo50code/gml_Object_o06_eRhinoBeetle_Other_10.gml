if (instance_exists(o06__Game))
    scrSfx(o06__Game.soundBonkWallHard[scrChoose(0, 1, 2)], 60);

if (zVel == 0 && z == 0)
{
    playerCollide = false;
    var _dir = ballDir;
    ballDir = point_direction(x, y, xprevious, yprevious);
    
    repeat (8)
    {
        if (place_meeting(x, y, bumpedBy))
        {
            x += lengthdir_x(1, ballDir);
            y += lengthdir_y(1, ballDir);
        }
        else
        {
            break;
        }
    }
    
    ballDir = _dir;
    
    if (!isRamming)
        ballSpeed = max(bumpedBy.ballSpeed * 0.75, 1);
    
    isMoving = true;
    bumpedSpin = true;
    zVel = 1;
    aliveTime = 0;
    
    with (bumpedBy)
    {
        if (other.isRamming)
        {
            scr06_SetMovement(UnknownEnum.Value_0, other.ballSpeedHorz / 2, other.ballSpeedVert / 2, true);
            other.ballSpeed = 0;
            other.isRamming = false;
        }
        else
        {
            other.ballDir = point_direction(x, y, other.x, other.y);
            scr06_SetMovement(UnknownEnum.Value_1, other.ballSpeed, point_direction(other.x, other.y, x, y), false);
        }
    }
    
    returnLerp = 0;
    atX = x;
    atY = y;
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
