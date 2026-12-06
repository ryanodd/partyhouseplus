if (visible && !dead && state != 99 && invincibility == 0)
{
    with (o26__Game)
        scrSfx(soundPlayerDie, 80);
    
    sprite_index = sprDie;
    image_speed = 0.2;
    image_index = 0;
    hspd = 0;
    vspd = 0;
    moveCount = 90;
    slideCount = 0;
    dead = true;
    
    if (verify(ball))
    {
        ball.vspeed = -3;
        
        if (faceLeft)
            ball.hspeed = -1;
        else
            ball.hspeed = 1;
        
        event_user(9);
    }
}
