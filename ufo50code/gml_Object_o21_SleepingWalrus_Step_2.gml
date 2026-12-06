if (awakeTimer)
{
    awakeTimer--;
    
    if (awakeTimer == 0)
        state = STATE_AWAKENED;
}
else if (runTimer)
{
    runTimer--;
    
    if (runTimer == 0)
        state = STATE_RUNNING;
}
else
{
    timer++;
}

if (state == STATE_ASLEEP && !awakeTimer)
{
    if ((timer % freq) == 0)
    {
        if (image_index == FRAME_SLEEP1)
            image_index = FRAME_SLEEP2;
        else
            image_index = FRAME_SLEEP1;
    }
}
else if (state == STATE_AWAKENED)
{
    if (image_index != FRAME_SIT && image_index != FRAME_TURN1 && image_index != FRAME_TURN2)
    {
        timer = 0;
        image_index = FRAME_SIT;
    }
    
    if (timer == 16)
    {
        image_index = FRAME_TURN1;
    }
    else if (timer == 32)
    {
        image_index = FRAME_TURN2;
    }
    else if (timer == 48)
    {
        image_index = FRAME_TURN1;
    }
    else if (timer >= 64)
    {
        image_index = FRAME_SIT;
        timer = 0;
    }
}
else if (state == STATE_SIT)
{
    timer = 0;
    image_index = FRAME_SIT;
}
else if (state == STATE_SHOUT)
{
    timer = 0;
    image_index = FRAME_SIT;
}
else if (state == STATE_RUNNING)
{
    faceDirection = 1;
    direction = 0;
    speed += 0.2;
    
    if (speed > MAX_SPEED)
        speed = MAX_SPEED;
    
    if (image_index != FRAME_WALK1 && image_index != FRAME_WALK2 && image_index != FRAME_WALK3)
    {
        timer = 0;
        image_index = FRAME_WALK1;
    }
    
    if (timer == 6)
    {
        image_index = FRAME_WALK2;
    }
    else if (timer == 12)
    {
        image_index = FRAME_WALK3;
    }
    else if (timer >= 18)
    {
        image_index = FRAME_WALK1;
        timer = 0;
    }
}
else if (state == STATE_SWIMMING)
{
    degreePos += 1.5;
    
    if (degreePos > 359)
        degreePos = 0;
    
    if ((degreePos % 90) == 0)
        instance_create(x + (8 * faceDirection), y - 20, o21_Bubble);
    
    if (image_index != FRAME_FLAP1 && image_index != FRAME_FLAP2 && image_index != FRAME_FLAP3)
    {
        timer = 0;
        image_index = FRAME_FLAP1;
    }
    
    if (timer == 12)
    {
        image_index = FRAME_FLAP2;
    }
    else if (timer == 24)
    {
        image_index = FRAME_FLAP3;
    }
    else if (timer >= 36)
    {
        image_index = FRAME_FLAP1;
        timer = 0;
    }
}
