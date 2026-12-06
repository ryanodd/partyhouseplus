if (state < 120)
{
    if (life < 105)
    {
        life = 105;
        lifeP = 105;
    }
}
else if (state < 150)
{
    if (life <= 100)
    {
        muteBGM();
        
        with (o08_Mas)
            scrSfx(soundBossDie, 80);
        
        nonCollision = true;
        life = 100;
        lifeP = 100;
        xMove = false;
        fireballActive = false;
        
        with (o08_Isabell)
            shoot = false;
        
        with (o08_eShot01)
            instance_destroy();
        
        with (o08_fBul01)
            instance_destroy();
        
        with (o08_Warn2)
            instance_destroy();
        
        with (o08_enemy21)
            instance_destroy();
        
        with (o08_enemy18)
            instance_destroy();
        
        for (var i = 0; i < 2; i++)
        {
            with (node[i])
                instance_destroy();
        }
        
        tAtt = 0;
        state = 150;
    }
}
