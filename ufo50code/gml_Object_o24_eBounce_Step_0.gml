if (activeState == STATE_INACTIVE)
    exit;

ysp += 0.1;

if (ysp >= 0)
{
    if (!instance_place(x, y + 1, oBlockPar))
    {
        scrMovY(ysp);
    }
    else
    {
        if (ysp > 2)
        {
            with (o24_Mas)
            {
                scrSfx(soundEnemyLandHard, 80);
                tScreenShake = 10;
            }
            
            var fx = scrFX(sFX_Dust, 0.5, x - 12, y + 8);
            fx = scrFX(sFX_Dust, 0.5, x + 12, y + 8);
            fx.image_xscale = -1;
        }
        
        if (pbounce != -1.5)
            ysp = scrChoose(-1.5, -3);
        else
            ysp = -3;
        
        pbounce = ysp;
    }
}
else
{
    scrMovY(ysp);
}

if (instance_place(x + face, y, oBlockPar))
    face *= -1;

scrMovX(face);
