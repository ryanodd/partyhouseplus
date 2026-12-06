function scr12_BattleCheckPlayerEvasion(arg0)
{
    var _randRoll = rand(1, 100);
    var _targetPlayer = party[arg0];
    
    if (!instance_exists(_targetPlayer) || !instance_exists(battleParty[arg0]))
        return false;
    
    if (_randRoll < (_targetPlayer.evd + (battleParty[arg0].defend * _targetPlayer.evd) + scr12_ItemStatBonus(arg0, ITEM_STAT_NECKLACE)))
        return true;
    
    return false;
}
