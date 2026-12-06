if (disableAll)
    exit;

event_inherited();

with (o42_Game)
{
    if (alt[other.fightID])
        other.burstSprite = s42_NailBurstAlt;
}

if (justDeflected)
{
    var fx = scr42_FX(burstSprite, 1/3, x, y);
    
    with (fx)
        fightID = other.fightID;
    
    instance_destroy();
    exit;
}

if (y >= 216)
{
    instance_destroy();
    exit;
}

if (timer == 15)
{
    var fx = scr42_FX(burstSprite, 1/3, x, y);
    
    with (fx)
        fightID = other.fightID;
    
    instance_destroy();
    exit;
}

if (bbox_left < o42_Game.LEFT_BOUNDARY || bboxRight() >= o42_Game.RIGHT_BOUNDARY)
{
    var fx = scr42_FX(burstSprite, 1/3, x, y);
    
    with (fx)
        fightID = other.fightID;
    
    instance_destroy();
    exit;
}
