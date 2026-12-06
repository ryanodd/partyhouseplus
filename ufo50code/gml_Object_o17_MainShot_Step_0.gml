event_inherited();

if (sprite_index == s17_p2shot && moveCount < 1)
{
    xVel = sin(moveCount + 1.5707963267948966) * 20;
    moveCount -= 1;
    x += xVel;
}
else if (sprite_index == s17_p3shot && moveCount > 0)
{
    if (moveCount > 0)
        moveCount -= 1;
    
    if (moveCount == 0)
    {
        sprite_index = s17_p3shotLong;
        direction = 90;
        image_speed = 0.2;
    }
}
else if (sprite_index == s17_p3laser)
{
    if (instance_exists(oPlayer))
        x = oPlayer.x;
}
