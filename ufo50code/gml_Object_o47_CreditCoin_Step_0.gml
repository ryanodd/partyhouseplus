ysp += ugrav;

if (place_meeting(x, y, oPlayer))
{
    with (o47_Control)
        scrSfx(soundExtendGet, 85);
    
    scrWin(global.GARDEN_WIN);
    
    with (oPlayer)
    {
        var lifeBonus = 2;
        credit += lifeBonus;
        
        if (verify(o47_Control))
        {
            if (credit > o47_Control.mostLives)
                o47_Control.mostLives = credit;
        }
        
        with (instance_create(x, y, o47_RisingText))
            text = scrStringVal("life_bonus", lifeBonus);
    }
    
    instance_destroy();
    exit;
}

if (y < 16)
{
    ysp = 0;
    y = 16;
}

if ((y + ysp) > 160)
{
    y = 160;
    ysp *= -0.75;
    
    if (ysp >= -2)
        ysp = -2;
}

y += ysp;
