if (!rescued)
{
    sprite_index = s04_Baby;
    image_speed = 0;
}
else if (home)
{
    sprite_index = s04_BabyEntering;
    image_speed = 0.1;
}
else if (moveTimer)
{
    if (camo == GRASS)
        sprite_index = s04_BabyWalkingGrass;
    else if (camo == ROCK)
        sprite_index = s04_BabyWalkingRock;
    else if (camo == SAND)
        sprite_index = s04_BabyWalkingSand;
    else if (camo == SWAMP)
        sprite_index = s04_BabyWalkingSwamp;
    else if (camo == LOG)
        sprite_index = s04_BabyWalkingLog;
    else
        sprite_index = s04_BabyWalking;
    
    image_speed = 0.25;
}
else
{
    if (camo == GRASS)
        sprite_index = s04_BabyGrass;
    else if (camo == ROCK)
        sprite_index = s04_BabyRock;
    else if (camo == SAND)
        sprite_index = s04_BabySand;
    else if (camo == SWAMP)
        sprite_index = s04_BabySwamp;
    else if (camo == LOG)
        sprite_index = s04_BabyLog;
    else
        sprite_index = s04_Baby;
    
    image_speed = 0;
}
