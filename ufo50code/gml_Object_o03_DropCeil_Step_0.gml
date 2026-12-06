if (state == 0)
{
    if (collision_rectangle(x, y, x + 64, y + 64, oPlayer, 0, 0))
    {
        ySpeed = 0.001;
        state = 1;
    }
}
else if (state == 1)
{
    var ground = instance_place(x, y + ySpeed, oBlockPar);
    
    if (!verify(ground))
    {
        ySpeed *= 1.1;
        y += ySpeed;
    }
    else
    {
        with (o03_Mas)
            scrSfx(soundBigThud, 80);
        
        y = ground.y - 16;
        set_yview(-2);
        
        with (o03_Mas)
            screenshake = 5;
        
        state = 10;
    }
}
