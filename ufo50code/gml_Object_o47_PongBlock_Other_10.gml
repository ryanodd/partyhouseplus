with (o47_Control)
    scrSfx(soundPongBlockBreak, 55);

if (verify(o47_BossExplosion))
{
    o47_BossExplosion.bonusmulti += 1;
    enemypoint += (floor(enemypoint / 4) * o47_BossExplosion.bonusmulti);
}

with (instance_create(x, y, o47_RisingText))
{
    if (verify(oPlayer))
    {
        switch (oPlayer.driftgrade)
        {
            case 1:
                break;
            
            case 2:
                textcolor = global.palette[4];
                break;
            
            case 3:
                textcolor = global.palette[7];
                textflash = 16777215;
                break;
        }
        
        text = string(other.enemypoint);
        ysp = -1;
        alarm[0] = 60;
        alarm[1] = 10;
        stepinterval = 3;
        depth = -300;
    }
}

scr47PlayerScore(enemypoint);
instance_destroy();
