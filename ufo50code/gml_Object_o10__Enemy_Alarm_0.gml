if (createBubbles && scrOnScreenEx(8))
{
    if (hp > 0 && invincibility >= 0)
        instance_create(x, y, o10_fxBubbleSmall);
    
    alarm[0] = 120;
}
