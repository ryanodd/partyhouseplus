function scr12_BattleProtectCheck()
{
    if (protector != -1)
    {
        if (protector != target && scr12_PartyIsHurt(player.hp, player.hpMax))
        {
            obj = instance_create(battleParty[target].x + 32, battleParty[target].y, o12_battleCharProtect);
            obj.type = party[protector].type;
            battleParty[protector].invisCount = 60;
            player = party[protector];
            target = protector;
        }
    }
}
