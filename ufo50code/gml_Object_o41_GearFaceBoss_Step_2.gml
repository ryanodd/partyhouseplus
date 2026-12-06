if (disableMovement)
    exit;

event_inherited();
image_speed = 0;

if (needsBossUpdate)
{
    needsBossUpdate = false;
    
    with (head)
    {
        x = other.subX;
        aX = x;
        y = other.subY;
        aY = y;
    }
    
    headAttached = subFlag;
}

if (headAttached)
{
    with (head)
    {
        x = other.x + (other.headX * other.faceDirection);
        y = other.y + other.headY;
        aX = x;
        aY = y;
        faceDirection = other.faceDirection;
    }
}

with (head)
{
    other.subX = x;
    other.subY = y;
}

with (head)
{
    if (harmful)
        sprite_index = s41_GearFaceHeadHarmful;
    else
        sprite_index = s41_GearFaceHead;
}
