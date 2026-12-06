if (global.cheatID == 1)
{
    sprite_index = s35_CombatBug;
    o35_Game.attackPow = 10;
    o35_Game.attackPowCrit = 25;
    myDefense = 4;
    hopCountMax = 12;
    hasShield = true;
    shieldDura = 99999;
    shield_index = -1;
    weapon_index = -1;
    exit;
}

var _weapontraits = scr35_EquipmentTraits(ds_map_find_value(o35_Game.myInventory, "WEAPON"));

if (ds_map_find_value(o35_Game.myInventory, "WEAPON") != -1 && _weapontraits[1] != -1)
{
    hasWeapon = true;
    o35_Game.attackPow = _weapontraits[2] + (o35_Game.statSTR - 5);
    o35_Game.attackPowCrit = _weapontraits[3] + (o35_Game.statSTR - 5);
    stamCostAttack = max(_weapontraits[5] - (o35_Game.statSTR - 5), inRecordOrPlayback() ? 1 : ceil(_weapontraits[5] * 0.6));
    myAttackSpeed = clamp(1 * (_weapontraits[5] + (max(0, o35_Game.statSTR - 10) * 0.1)), 0.5, 1);
    weapon_index = _weapontraits[7];
    
    if (_weapontraits[8] & 1)
        attackHighCrit = true;
    
    if (_weapontraits[8] & 2)
        attackIgnoreDef = true;
    
    if (_weapontraits[8] & 4)
        attackCritStun = true;
    
    if (_weapontraits[8] & 8)
        attackDamageVsArmor = 1;
    
    if (_weapontraits[8] & 16)
        attackDamageVsArmor = 2;
    
    if (_weapontraits[8] & 32)
        attackCritVsArmor = 1;
    
    if (_weapontraits[8] & 64)
        attackCritVsArmor = 2;
    
    if (_weapontraits[8] & 128)
        attackHasReach = true;
    
    if (_weapontraits[8] & 256)
        attackHasWidth = true;
    
    if (_weapontraits[8] & 512)
    {
        attackCharge = true;
        attackProjectile = o35_Game.hpMax * 0.75;
        attackCostsMP = 3;
    }
    
    if (_weapontraits[8] & 1024)
        hurtMeMore = 1;
}

var _armortraits = scr35_EquipmentTraits(ds_map_find_value(o35_Game.myInventory, "ARMOR"));

if (ds_map_find_value(o35_Game.myInventory, "ARMOR") != -1 && _armortraits[1] != -1)
{
    myDefense = _armortraits[2];
    stamCostHop = (_armortraits[2] * 2) + 4;
    stamCountMax = (60 + (_armortraits[3] * 5) + (_armortraits[2] * 2)) - o35_Game.statSTR;
    hopCountMax = clamp((8 - (_armortraits[3] * 2)) + (o35_Game.statSTR - 5), 5, 10);
    baseWalkSpeed = clamp((3 - (_armortraits[3] * 0.5)) + ((o35_Game.statSTR - 5) * 0.5), 1.5, 3);
    sprite_index = _armortraits[4];
    
    if (_armortraits[5] & 1)
        stamCostHop = round(stamCostHop / 2);
    
    if (_armortraits[5] & 2)
        hopCountMax = 0;
    
    if (_armortraits[5] & 4)
        baseWalkSpeed *= 1.5;
    
    if (_armortraits[5] & 8)
        baseWalkSpeed *= 0.75;
    
    if (_armortraits[5] & 16)
        stamChargeRate = 0.75;
    
    if (_armortraits[5] & 32)
        stamChargeRate = 1.5;
    
    if (_armortraits[5] & 64)
        hurtGainMP = true;
    
    if (_armortraits[5] & 128)
        counterPoison = 5;
    
    if (_armortraits[5] & 256)
        regenHp = true;
}

var _shieldtraits = scr35_EquipmentTraits(ds_map_find_value(o35_Game.myInventory, "SHIELD"));

if (ds_map_find_value(o35_Game.myInventory, "SHIELD") != -1 && _shieldtraits[1] != -1)
{
    shieldStam = _shieldtraits[2];
    shieldDura = _shieldtraits[3];
    shield_index = _shieldtraits[4];
    
    if (_shieldtraits[5] & 1)
        stamCostHop = round(stamCostHop / 2);
    
    if (_shieldtraits[5] & 2)
        hopCountMax = 0;
    
    if (_shieldtraits[5] & 4)
        baseWalkSpeed *= 1.5;
    
    if (_shieldtraits[5] & 8)
        baseWalkSpeed *= 0.75;
    
    if (_shieldtraits[5] & 16)
        stamChargeRate = 0.75;
    
    if (_shieldtraits[5] & 32)
        stamChargeRate = 1.5;
    
    if (_shieldtraits[5] & 64)
        hurtGainMP = true;
    
    if (_shieldtraits[5] & 128)
        attackPoison = 5;
    
    if (_shieldtraits[5] & 256)
        attackCharge = true;
    
    hasShield = shieldDura > 0;
    
    if (o35_Game.shieldUnbreakable && hasShield)
        shieldDura = 9999999;
}

if (shieldDura == -1)
    hasShield = false;
