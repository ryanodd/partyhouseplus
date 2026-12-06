var obj = instance_create(x, y, o35_pHit);

if (sprite_index == s35_pStrike2)
{
    obj.strikeDir = 1;
    obj.image_xscale = 2;
    obj.image_angle = 45;
}
else if (sprite_index == s35_pStrike3)
{
    obj.strikeDir = 2;
    obj.image_xscale = 2;
}

obj.critIncrement = critIncrement;
obj.isCritical = isCritical;
obj.isPoisoned = isPoisoned;
obj.isBurning = isBurning;
obj.isSlowed = isSlowed;
obj.attackPow = attackPow;
obj.canPierce = canPierce;
obj.canStun = canStun;
obj.ignoreDef = ignoreDef;
obj.image_xscale = image_xscale;
obj.attackDamageVsArmor = attackDamageVsArmor;
obj.attackCritVsArmor = attackCritVsArmor;
obj.canBeBlocked = canBeBlocked;
