function scr48_InitAtom()
{
    newAtom = instance_create(x, y, o48_Struct);
    newAtom.map = "";
    newAtom.resourceType = -1;
    newAtom.maxResources = false;
    newAtom.leanLeft = false;
    newAtom.enemyType = -1;
    newAtom.maxEnemies = true;
    newAtom.itemType = -1;
    newAtom.hasHealthUpgrade = false;
    newAtom.friendlySpecies = scrIRandomRange(0, NUM_FRIENDLIES - 1);
    newAtom.friendlyRole = -1;
    newAtom.friendlyGetResource = false;
    newAtom.friendlyGetAmount = false;
    newAtom.friendlyGiveResource = false;
    newAtom.friendlyGiveAmount = false;
    newAtom.friendlyMessage = "";
    newAtom.startRoom = false;
    newAtom.gateType = -1;
    newAtom.gateItem = -1;
    newAtom.hole = false;
    newAtom.jutOut = false;
    newAtom.jutDirection = -1;
    return newAtom;
}
