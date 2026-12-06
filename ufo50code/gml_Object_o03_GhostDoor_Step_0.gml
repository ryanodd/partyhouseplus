if (state == 0)
{
    ufo = instance_place(x, y, oPlayer);
    
    if (!verify(ufo))
    {
        exit;
    }
    else
    {
        with (o03_Mas)
            scrSfx(soundGhostDoor, 60);
        
        image_speed = 0.2;
        xx[delay] = ufo.x;
        yy[delay] = ufo.y;
        state = 1;
    }
}
else if (state == 1)
{
    if (verify(ufo))
    {
        if (t < delay)
        {
            xx[delay - t] = ufo.x;
            yy[delay - t] = ufo.y;
            t++;
        }
        else
        {
            with (o03_Mas)
            {
                scrBGM(bgm03_ghost);
                stateBgm = 2;
            }
            
            var _ghost = instance_create(xx[delay], yy[delay], o03_eGhost);
            _ghost.target = ufo;
            _ghost.delay = delay;
            
            for (var i = delay; i >= 0; i--)
            {
                _ghost.xx[i] = xx[i];
                _ghost.yy[i] = yy[i];
            }
            
            t = 0;
            state = 2;
        }
    }
}

if (!verify(ufo))
{
    image_speed = 0.05;
    t = 0;
    state = 0;
}
