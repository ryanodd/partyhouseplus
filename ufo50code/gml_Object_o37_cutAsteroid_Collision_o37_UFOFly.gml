if (state == 0)
{
    scrBGM(bgm37_intro);
    
    if (verify(o37_Game))
        scrSfx(o37_Game.soundIntroAsteroidHit, 50);
    
    with (other)
    {
        if (state == 0)
        {
            state = 1;
            alarm[0] = 1;
            yVel = 0;
            shakeCount = 60;
        }
    }
    
    xoff = other.x - x;
    yoff = other.y - y;
    state = 1;
}
