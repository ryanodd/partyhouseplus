function scr09_StoreWeapons()
{
    if (o09__Game.p1_hp > 0)
    {
        with (oPlayer)
        {
            if (player == 0)
            {
                if (hasWeapon)
                    o09__Game.p1_item = itemType;
                else
                    o09__Game.p1_item = -1;
            }
        }
    }
    
    if (o09__Game.numPlayers > 1 && o09__Game.p2_hp > 0)
    {
        with (oPlayer)
        {
            if (player == 1)
            {
                if (hasWeapon)
                    o09__Game.p2_item = itemType;
                else
                    o09__Game.p2_item = -1;
            }
        }
    }
}
