event_inherited();

if (talking)
{
    image_speed = 0.1;
}
else if (!onGround)
{
    image_speed = 0.3;
}
else
{
    image_index = 0;
    image_speed = 0;
}

var arrow = scrJPlat_CollisionJT(o41_LeftArrowStart);

if (verify(arrow))
{
    faceDirection = LEFT;
    
    with (arrow)
        instance_destroy();
}

if (autoLook)
{
    if (scr41_OnScreen(id))
        lookTimer++;
    
    if (lookTimer >= 50 && verify(o41_Mini))
    {
        lookTimer = 0;
        
        if (abs(o41_Mini.y - y) <= 32 && abs(o41_Mini.x - x) <= 96)
        {
            if (o41_Mini.x <= x)
                faceDirection = LEFT;
            else
                faceDirection = RIGHT;
        }
    }
}
