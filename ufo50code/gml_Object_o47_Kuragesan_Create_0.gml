event_inherited();
depth = -200;

if (verify(o47_Control))
    enemypoint = o47_Control.POINTS_KURAGESAN;

hpdefault = 3;
hp = hpdefault;
debrisamount = 2;

with (o47_Control)
    jellocount = (jellocount + 2) % 3;

if (verify(o47_Control))
{
    switch (o47_Control.jellocount)
    {
        case 0:
            sprite_index = s47_Kuragesan;
            debrisindex = 10;
            break;
        
        case 1:
            sprite_index = s47_KurageOrange;
            debrisindex = 11;
            break;
        
        case 2:
            sprite_index = s47_KuragePurple;
            debrisindex = 12;
            break;
    }
}

bounce = 0;
landed = false;
time = x;
comingfromside = 0;

if (x < 0)
    comingfromside = -1;
else if (x > room_width)
    comingfromside = 1;

if (comingfromside != 0)
    xsp = -0.75 * spawnSide;
else
    xsp = 0;

yspmax = 2;
ugrav = 0.025;
image_speed = 0;
