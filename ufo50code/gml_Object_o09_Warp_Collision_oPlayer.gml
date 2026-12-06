if (!instance_exists(o09__Game))
    exit;

if (!canExit)
    exit;

muteBGM();

with (o09__Game)
    scrSfx(soundTransition, 80);

with (oGame)
    fadeOut = true;

canExit = false;

with (o09__Game)
    state = GAMESTATE_SURVIVAL_JUMP;

if (other.carrying)
{
    with (other)
    {
        if (faceLeft)
            scr09_DropItem(0, 0, id, itemHP, x, y, 48, 1, 0, 0, 0.25);
        else
            scr09_DropItem(0, 0, id, itemHP, x, y, 48, -1, 0, 0, 0.25);
        
        carrying = false;
        itemType = -1;
    }
}

if (o09__Game.p1_hp > 0)
{
    with (oPlayer)
    {
        if (player == 0 && hasWeapon)
            o09__Game.p1_item = itemType;
        else
            o09__Game.p1_item = -1;
    }
}

if (o09__Game.numPlayers > 0 && o09__Game.p2_hp > 0)
{
    with (oPlayer)
    {
        if (player == 1 && hasWeapon)
            o09__Game.p2_item = itemType;
        else
            o09__Game.p2_item = -1;
    }
}
