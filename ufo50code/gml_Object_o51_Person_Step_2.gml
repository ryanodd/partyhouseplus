event_inherited();

if (walkAnimCounter++ >= WALK_ANIM_SPEED)
{
    walkAnimFrame = !walkAnimFrame;
    walkAnimCounter = 0;
}

if (shakeCount > 0)
{
    shakeX = randSpace(1);
    shakeY = randSpace(1);
    shakeCount -= 1;
}
else
{
    shakeX = 0;
    shakeY = 0;
}
