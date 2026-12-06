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

if (myPower == POWER_ARMOR)
{
    if (hp == 1 && level == ENEMY_ADULT)
        image_index = ENEMY_ADULT_UNARMORED;
    
    if (hp == 1 && level == ENEMY_QUEEN)
        image_index = ENEMY_QUEEN_UNARMORED;
}

if (myPower == POWER_BODYGUARDS)
{
    if (level == ENEMY_BODYGUARD)
        image_index = 5;
}

image_speed = 0;
depth = 500 - y;
