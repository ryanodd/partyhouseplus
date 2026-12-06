if (!ver(o04_Game))
    exit;

if (rescued && o04_Game.matchOver == o04_Game.DIED && !home)
{
    if (ver(o04_Home))
        scr04_MoveAtTarget(o04_Home.x + 8, o04_Home.y + 8, 1, false);
}

if (rescued && o04_Game.matchOver == o04_Game.HOME && !home)
{
    if (moveTimer)
    {
        moveTimer--;
        
        if (image_angle == 0)
            y--;
        
        if (image_angle == 90)
            x--;
        
        if (image_angle == 180)
            y++;
        
        if (image_angle == 270)
            x++;
    }
}

if (!home && !moveTimer && instance_position(x, y, o04_Home))
{
    scrSfx(o04_Game.soundMadeItHome, 50);
    safe = true;
    home = true;
    image_speed = 0;
}

if (home && (image_index + image_speed) >= image_number)
    instance_destroy();
