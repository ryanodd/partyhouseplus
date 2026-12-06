var _inv = ds_map_find_value(o35_Game.myInventory, "ITEM_LIST");
var _lockCount = 0;

with (o35_iDoor)
{
    if (locked)
    {
        _lockCount++;
        break;
    }
}

with (o35_DroppedItem)
{
    if (itemIs == UnknownEnum.Value_39)
        _lockCount--;
}

if (o35_Game.currentFloor > 0 && ((scrIRandom(10) <= (mobDifficulty + 1) && o35_Game.keyCount < _lockCount) || ((o35_Game.fightCount % 5) == 4 && o35_Game.keyCount == 0 && _lockCount > 0)))
{
    itemDrop = UnknownEnum.Value_39;
}
else if (scrIRandom(10) <= 1)
{
    var _foregroundEnemyIndex = 1;
    var _foregroundEnemyCount = array_length(mobCreatures[0]) - 1;
    
    if (_foregroundEnemyCount > 0)
    {
        repeat (_foregroundEnemyCount)
        {
            if (scrChoose(true, false))
            {
                _foregroundEnemyIndex++;
            }
            else
            {
                switch (mobCreatures[0][_foregroundEnemyIndex])
                {
                    case o35_eSlime:
                        itemDrop = UnknownEnum.Value_44;
                        break;
                    
                    case o35_eRat:
                        itemDrop = UnknownEnum.Value_42;
                        break;
                    
                    case o35_eOrc:
                        itemDrop = scrChoose(UnknownEnum.Value_41, UnknownEnum.Value_41, UnknownEnum.Value_4);
                        break;
                    
                    case o35_eSkeleton:
                        itemDrop = scrChoose(UnknownEnum.Value_45, UnknownEnum.Value_43);
                        
                        if (scrIRandom(10) == 1 && !scr35_PlayerHasItem(UnknownEnum.Value_5))
                            itemDrop = UnknownEnum.Value_5;
                        
                        break;
                    
                    case o35_eNaga:
                        itemDrop = scrChoose(UnknownEnum.Value_32, UnknownEnum.Value_41, UnknownEnum.Value_41);
                        
                        if (scrIRandom(10) == 1 && !scr35_PlayerHasItem(UnknownEnum.Value_5))
                            itemDrop = UnknownEnum.Value_5;
                        
                        break;
                    
                    case o35_eLizard:
                        itemDrop = scrChoose(UnknownEnum.Value_47, UnknownEnum.Value_31);
                        break;
                    
                    case o35_eJester:
                        itemDrop = UnknownEnum.Value_46;
                        break;
                    
                    case o35_eFormid:
                        itemDrop = UnknownEnum.Value_50;
                        break;
                    
                    case o35_eBehandler:
                        itemDrop = scrChoose(UnknownEnum.Value_43, UnknownEnum.Value_35, UnknownEnum.Value_33);
                        break;
                }
                
                break;
            }
        }
    }
}
else if (scrIRandom(10) <= 1 && o35_Game.currentFloor > 0)
{
    if (!scr35_PlayerHasItem(UnknownEnum.Value_40, 0, 3 + (o35_Game.currentFloor - 1)))
        itemDrop = UnknownEnum.Value_40;
}
else if (scrIRandom(20) <= 1 && o35_Game.currentFloor > 0)
{
    itemDrop = scrChoose(UnknownEnum.Value_37, UnknownEnum.Value_35, UnknownEnum.Value_36, UnknownEnum.Value_33, UnknownEnum.Value_34);
}

enum UnknownEnum
{
    Value_4 = 4,
    Value_5,
    Value_31 = 31,
    Value_32,
    Value_33,
    Value_34,
    Value_35,
    Value_36,
    Value_37,
    Value_39 = 39,
    Value_40,
    Value_41,
    Value_42,
    Value_43,
    Value_44,
    Value_45,
    Value_46,
    Value_47,
    Value_50 = 50
}
