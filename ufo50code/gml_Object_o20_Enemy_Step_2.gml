image_speed = 0;
depth = 500 - y;

if (family == PURPLE)
{
    if ((myPower % 2) == 1)
        sprite_index = s20_EnemyPurple;
    else
        sprite_index = s20_EnemyPurpleAlt;
}

if (family == ORANGE)
{
    if ((myPower % 2) == 1)
        sprite_index = s20_EnemyOrange;
    else
        sprite_index = s20_EnemyOrangeAlt;
}

if (family == BLUE)
{
    if ((myPower % 2) == 1)
        sprite_index = s20_EnemyBlue;
    else
        sprite_index = s20_EnemyBlueAlt;
}

image_index = level;

if (evolveTimer)
    evolveTimer--;

if ((round(evolveTimer / 8) % 2) == 1)
    image_index = level - 1;

if (myPower == POWER_ARMOR)
{
    var evolvingToAdult = false;
    
    with (o20_Game)
    {
        if (state == STATE_ENEMY_EVOLVE && other.level == ENEMY_ADULT)
        {
            if (familyToEvolve == PURPLE)
                evolvingToAdult = true;
        }
    }
    
    if (hp == 1 && image_index == ENEMY_ADULT && !evolvingToAdult)
        image_index = 5;
    
    if (hp == 1 && image_index == ENEMY_QUEEN)
        image_index = 6;
}

if (myPower == POWER_BODYGUARDS)
{
    if (level == ENEMY_BODYGUARD)
        image_index = 5;
    
    if (image_index == ENEMY_ADULT && invincible)
        image_index = 6;
    
    if (image_index == ENEMY_QUEEN && invincible)
        image_index = 7;
}
