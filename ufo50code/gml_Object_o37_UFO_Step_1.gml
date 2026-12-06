event_inherited();

if (tHit > 0 && bigSmokeTimer == 0)
{
    bigSmokeTimer = 120;
    alarm[0] = 1;
}

if (bigSmokeTimer > 0)
    bigSmokeTimer -= 1;

if (level == 0 && o37_Game.ufo > 0)
{
    level = o37_Game.ufo;
    img = 1;
    alarm[0] = -1;
    
    with (o37_ShipPart)
        instance_destroy();
}
