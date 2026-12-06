if (disableMovement)
    exit;

event_inherited();

if (scr41_OnScreen(id))
    moveTimer++;

if ((moveTimer == 80 || moveTimer == 160) && verify(o41_Mini))
{
    if ((o41_Mini.y - y) <= 64 && o41_Mini.y > y)
    {
        TURN_AT_EDGE = false;
        
        if (o41_Mini.x <= x)
            faceDirection = LEFT;
        else
            faceDirection = RIGHT;
    }
    else
    {
        TURN_AT_EDGE = true;
    }
}

if (moveTimer >= 160)
    mode = STOP;

if (moveTimer == 200)
{
    with (o41_Game)
        scrSfx(soundEnemyHexanToss, 30);
    
    var spear = instance_create(x, y, o41_EnemyHexanSpear);
    
    with (spear)
    {
        faceDirection = other.faceDirection;
        deltaX = faceDirection * 6;
        owner = other.id;
    }
}

if (moveTimer == 232)
{
    mode = PATROL;
    moveTimer = 0;
}
