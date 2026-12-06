if (deltaX > 0)
    faceDirection = 1;
else if (deltaX < 0)
    faceDirection = -1;

if (hp >= 3)
{
    if (state == EATING)
        sprite_index = s29_Enemy5Eat;
    else
        sprite_index = s29_Enemy5;
}
else if (hp == 2)
{
    if (state == EATING)
        sprite_index = s29_Enemy5EatHurt;
    else
        sprite_index = s29_Enemy5Hurt;
}
else if (state == EATING)
{
    sprite_index = s29_Enemy5EatHurt2;
}
else
{
    sprite_index = s29_Enemy5Hurt2;
}
