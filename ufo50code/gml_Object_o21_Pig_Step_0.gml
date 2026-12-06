event_inherited();

if (!verify(o21_Game))
    exit;

var waldorf;

if (!verify(o21_Waldorf))
    exit;
else
    waldorf = o21_Waldorf.id;

if (waldorf.state == waldorf.LISTENING || waldorf.state == waldorf.READING || waldorf.state == waldorf.SHOPPING)
    exit;

timer++;

if (!scrOnScreenEx(0))
    timer = 0;

if (verify(bounceID) && (abs(bounceX) + abs(bounceY)) >= 1)
{
    scrSfx(o21_Game.soundBump, 70);
    scrFX(s21_Pow, 0.5, round((x + bounceID.x) / 2), round((y + bounceID.y) / 2));
    scrFFrame(8);
    
    if (abs(bounceX) >= 4 && hasShell)
    {
        instance_create(x, y, o21_FallingShell);
        hasShell = false;
    }
}

if (state == GUARDING)
{
    image_speed = 0.05;
    sprite_index = s21_Pig;
    
    if (onGround)
    {
        if (waldorf.x < x)
            faceDirection = LEFT;
        else
            faceDirection = RIGHT;
    }
    
    if (pauseTimer)
        pauseTimer--;
    
    if (pauseTimer == 0 && onGround && waldorf.onGround && !waldorf.disableWaldorf && deltaX == 0 && abs(waldorf.y - y) <= 8 && abs(waldorf.x - x) <= 128 && waldorf.state != waldorf.SEARCHING && waldorf.state != waldorf.RESCUED)
    {
        scrSfx(o21_Game.soundPigAngry, 40);
        state = ANGRY;
        angerTimer = 0;
    }
}

if (state == ANGRY)
{
    image_speed = 0.2;
    sprite_index = s21_PigAngry;
    
    if (onGround)
    {
        if (waldorf.x < x)
            faceDirection = LEFT;
        else
            faceDirection = RIGHT;
    }
    
    angerTimer++;
    
    if (angerTimer >= 100 && onGround && waldorf.state != waldorf.SEARCHING && waldorf.state != waldorf.RESCUED)
    {
        scrSfx(o21_Game.soundPigDash, 60);
        state = CHARGING;
    }
    
    if (!onGround)
    {
        state = GUARDING;
        pauseTimer = 64;
        angerTimer = 0;
    }
}

if (state == CHARGING)
{
    image_speed = 0.1;
    sprite_index = s21_Pig;
    
    if (onGround)
        scrJPlat_Accelerate(id, BUMP_SPEED, 0, faceDirection, 0);
    
    if ((faceDirection == RIGHT && instance_place(x + 1, y, waldorf)) || (faceDirection == LEFT && instance_place(x - 1, y, waldorf)))
    {
        state = GUARDING;
        pauseTimer = 64;
        angerTimer = 0;
    }
    
    if (!onGround)
    {
        state = GUARDING;
        pauseTimer = 64;
        angerTimer = 0;
    }
    
    if ((faceDirection == RIGHT && instance_place(x + 1, y, o21_Block)) || (faceDirection == LEFT && instance_place(x - 1, y, o21_Block)))
    {
        state = GUARDING;
        pauseTimer = 64;
        angerTimer = 0;
    }
}

if (o21_Game.windDirection != 0 && !onGround)
    scrJPlat_Accelerate(id, o21_Game.WIND_STRENGTH, 0, o21_Game.windDirection, 1);

if (deltaX > SPEED_LIMIT)
    deltaX = SPEED_LIMIT;
else if (deltaX < -SPEED_LIMIT)
    deltaX = -SPEED_LIMIT;

if (y > o21_Game.LEVEL_BOTTOM)
    instance_destroy();
