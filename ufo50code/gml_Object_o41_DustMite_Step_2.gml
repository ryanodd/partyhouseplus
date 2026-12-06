if (!initialDirSet)
{
    initialDirSet = true;
    
    with (o41_Mini)
    {
        if (x > other.x)
            other.faceDirection = RIGHT;
        else
            other.faceDirection = LEFT;
    }
}

if (disableMovement)
    exit;

event_inherited();
image_speed = 0.2;
