var _ball = instance_place(x, y, o03_BasketBall);

if (verify(_ball))
{
    with (_ball)
    {
        dflash = 20;
        xSpeed = 0;
        ySpeed = 0;
    }
    
    instance_destroy();
    exit;
}

if (place_meeting(x, y, oBlockPar))
    instance_destroy();
