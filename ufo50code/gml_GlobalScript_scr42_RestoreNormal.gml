function scr42_RestoreNormal()
{
    gravityOn = true;
    ignoreFloor = false;
    ignoreWalls = false;
    inMelee = false;
    meleeRecovery = false;
    wasBlocked = false;
    coolDownTimer = 0;
    
    with (slash)
        instance_destroy();
    
    specialMelee = false;
    dodged = false;
    meleeHit = false;
    grappleState = false;
    hovering = false;
    inElevator = false;
    holdingBomb = false;
    
    with (o42_Bomb)
    {
        if (fightID == other.fightID)
            inHand = false;
    }
    
    jetting = false;
    charging = false;
    aiming = false;
}
