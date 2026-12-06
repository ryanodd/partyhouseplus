function scr09_SetAnim()
{
    animState = argument[0];
    animStart = argument[1];
    animEnd = argument[2];
    animSpeed = argument[3];
    
    if (argument_count > 4)
        animSpeedSecondary = argument[4];
    
    animFrame = 0;
    alarm[0] = animSpeed;
}
