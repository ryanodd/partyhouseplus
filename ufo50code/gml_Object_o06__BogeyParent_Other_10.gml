scrSfx(sfx_bonk06, 60);
playerCollide = false;

with (bumpedBy)
{
    ballDir = point_direction(x, y, xprevious, yprevious);
    
    repeat (8)
    {
        if (place_meeting(x, y, other.id))
        {
            y += lengthdir_y(1, ballDir);
            x += lengthdir_x(1, ballDir);
        }
        else
        {
            break;
        }
    }
}

ballDir = point_direction(bumpedBy.x, bumpedBy.y, x, y);
ballSpeed = max(bumpedBy.ballSpeed * 0.75, 1);
isMoving = true;
zVel = 1;
aliveTime = 0;
bumpedSpin = true;

with (bumpedBy)
{
    ballDir = point_direction(other.x, other.y, x, y);
    ballSpeed = other.ballSpeed;
}
