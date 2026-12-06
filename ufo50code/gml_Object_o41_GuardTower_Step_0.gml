x += 32;
onScreen = scrOnScreenMargin(192, 600);
x -= 32;

if (!onScreen)
    exit;

if (disableMovement)
    exit;

with (plat1)
{
    x = other.x;
    y = other.y;
}

with (plat2)
{
    x = other.x + 32;
    y = other.y;
}

leftTimer++;

if ((leftTimer % 20) == 0)
{
    leftTarget = -4;
    
    with (o41__Thrown)
    {
        var middleX = (bboxRight() + bbox_left) / 2;
        var middleY = (bboxBottom() + bbox_top) / 2;
        
        if (middleX < (other.x + 32) && middleX > ((other.x + 32) - 384) && middleY >= (other.y - 128) && middleY <= (other.y + 128))
            other.leftTarget = id;
    }
    
    with (o41__PickupCreature)
    {
        if (x < (other.x + 32) && x > ((other.x + 32) - 384) && y >= (other.y - 128) && y <= (other.y + 128))
            other.leftTarget = id;
    }
    
    if (verify(leftTarget))
    {
        var middleX, middleY;
        
        if (leftTarget.object_index == o41__Thrown)
        {
            middleX = (bboxRight(leftTarget) + leftTarget.bbox_left) / 2;
            middleY = (bboxBottom(leftTarget) + leftTarget.bbox_top) / 2;
        }
        else
        {
            middleX = leftTarget.x;
            middleY = leftTarget.y;
        }
        
        leftAng = point_direction(x + 4, y + 20, middleX, middleY);
        
        if (leftAng >= 157.5 && leftAng <= 207.5)
        {
            leftGunFrame = 1;
            leftSimpleAng = 180;
        }
        else if (leftAng < 157.7 && leftAng >= 112.5)
        {
            leftGunFrame = 0;
            leftSimpleAng = 135;
        }
        else if (leftAng > 207.5 && leftAng <= 247.5)
        {
            leftGunFrame = 2;
            leftSimpleAng = 225;
        }
        else
        {
            leftTarget = -4;
        }
    }
}

if (leftTimer == 80)
{
    if (verify(leftTarget))
    {
        with (o41_Game)
            scrSfx(soundCannonShot, 30);
        
        scr41_FireProjectile(o41_CannonBall, x + 4 + (12 * dcos(leftSimpleAng)), (y + 20) - (12 * dsin(leftSimpleAng)), 6 * dcos(leftAng), -6 * dsin(leftAng));
        leftTimer = 0;
    }
    else
    {
        leftTimer = 0;
    }
}

rightTimer++;

if ((rightTimer % 20) == 0)
{
    rightTarget = -4;
    
    with (o41__Thrown)
    {
        var middleX = (bboxRight() + bbox_left) / 2;
        var middleY = (bboxBottom() + bbox_top) / 2;
        
        if (middleX > (other.x + 32) && middleX < (other.x + 32 + 384) && middleY >= (other.y - 128) && middleY <= (other.y + 128))
            other.rightTarget = id;
    }
    
    with (o41__PickupCreature)
    {
        if (x > (other.x + 32) && x < (other.x + 32 + 384) && y >= (other.y - 128) && y <= (other.y + 128))
            other.rightTarget = id;
    }
    
    if (verify(rightTarget))
    {
        var middleX, middleY;
        
        if (rightTarget.object_index == o41__Thrown)
        {
            middleX = (bboxRight(rightTarget) + rightTarget.bbox_left) / 2;
            middleY = (bboxBottom(rightTarget) + rightTarget.bbox_top) / 2;
        }
        else
        {
            middleX = rightTarget.x;
            middleY = rightTarget.y;
        }
        
        rightAng = point_direction(x + 60, y + 20, middleX, middleY);
        
        if (rightAng <= 22.5 || rightAng >= 337.5)
        {
            rightGunFrame = 1;
            rightSimpleAng = 0;
        }
        else if (rightAng > 22.5 && rightAng <= 67.5)
        {
            rightGunFrame = 0;
            rightSimpleAng = 45;
        }
        else if (rightAng < 337.5 && rightAng >= 292.5)
        {
            rightGunFrame = 2;
            rightSimpleAng = 315;
        }
        else
        {
            rightTarget = -4;
        }
    }
}

if (rightTimer == 80)
{
    if (verify(rightTarget))
    {
        with (o41_Game)
            scrSfx(soundCannonShot, 30);
        
        scr41_FireProjectile(o41_CannonBall, x + 60 + (12 * dcos(rightSimpleAng)), (y + 20) - (12 * dsin(rightSimpleAng)), 6 * dcos(rightAng), -6 * dsin(rightAng));
        rightTimer = 0;
    }
    else
    {
        rightTimer = 0;
    }
}
