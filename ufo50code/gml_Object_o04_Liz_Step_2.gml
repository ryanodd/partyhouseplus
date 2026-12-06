if (home)
{
    sprite_index = s04_LizEntering;
    image_speed = 0.1;
}
else if (moveTimer)
{
    if (camo == GRASS)
        sprite_index = s04_LizWalkingGrass;
    else if (camo == ROCK)
        sprite_index = s04_LizWalkingRock;
    else if (camo == SAND)
        sprite_index = s04_LizWalkingSand;
    else if (camo == SWAMP)
        sprite_index = s04_LizWalkingSwamp;
    else if (camo == LOG)
        sprite_index = s04_LizWalkingLog;
    else
        sprite_index = s04_LizWalking;
}
else if (camo == GRASS)
{
    sprite_index = s04_LizGrass;
}
else if (camo == ROCK)
{
    sprite_index = s04_LizRock;
}
else if (camo == SAND)
{
    sprite_index = s04_LizSand;
}
else if (camo == SWAMP)
{
    sprite_index = s04_LizSwamp;
}
else if (camo == LOG)
{
    sprite_index = s04_LizLog;
}
else
{
    sprite_index = s04_Liz;
}
