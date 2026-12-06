scrGetInput(0);
tx = 0;
ty = 0;

if (pressUp)
    ty = -16;
else if (pressDown)
    ty = 16;

if (pressLeft)
    tx = -16;
else if (pressRight)
    tx = 16;

if (!instance_position(x + tx, y + ty, o35b_hackWall) && (x + tx) > 96 && (x + tx) < 272 && (y + ty) > 16 && (y + ty) < 192)
{
    x += tx;
    y += ty;
    
    if (instance_position(x, y, o35b_hackExit))
    {
        with (o35b_hackWall)
            instance_destroy();
        
        with (o35b_hackData)
            instance_destroy();
        
        with (o35b_hackExit)
            instance_destroy();
        
        with (o35b__Game)
            event_perform(ev_other, ev_user0);
    }
}
