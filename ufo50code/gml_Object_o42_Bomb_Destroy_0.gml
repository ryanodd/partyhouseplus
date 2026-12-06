if (y < 216)
{
    scrSfx(o42_Game.soundExplosionBig, 70);
    
    with (o42_Game)
        screenShake = 24;
    
    inHand = false;
    var owner;
    
    with (o42_Game)
        owner = fighter[other.fightID];
    
    with (owner)
        holdingBomb = false;
    
    var explosion = instance_create(x, y, o42_ExplosionBig);
    
    with (explosion)
    {
        fightID = other.fightID;
        imageSpeed = 1/3;
    }
}
