ox = 0;
oy = 0;
si = 3;
sirange = 3;
visRangeMax = 3;
visRangeMin = 0;

if (o35_Game.currentEnviron == 1)
{
    si = 71;
    visRangeMax = 2;
    sirange = 2;
}

if (o35_Game.currentEnviron == 2)
{
    si = 77;
    visRangeMax = 2;
    sirange = 2;
}

contains = "N/A";
isWall = false;
canMove = true;
contain_specific = ds_list_find_value(o35_Game.lootTable, 0);
ds_list_delete(o35_Game.lootTable, 0);
ds_list_add(o35_Game.lootTable, contain_specific);
containedName = "OTHER";

if (contain_specific < 0)
    contains = "ESSENCE";

if (contains != "ESSENCE")
{
    var _traits = scr35_EquipmentTraits(contain_specific);
    containedName = _traits[0];
    
    if (_traits[1] == 0)
        contains = "WEAPON";
    else if (_traits[1] == 1)
        contains = "ARMOR";
    else if (_traits[1] == 2)
        contains = "SHIELD";
    else if (_traits[1] == 3)
        contains = "OTHER";
}
else
{
    containedName = string(abs(contain_specific));
}

contain_text = "";
interactName[0] = scrString("examine_chest");
interactRange = 0;
used = false;
opened = false;
gemCount = 0;
gemValue = 0;

if (contain_specific == UnknownEnum.Value_40)
{
    gemValue = o35_Game.currentFloor + 1;
    contains = "GEMS";
}

debugSeen = false;

enum UnknownEnum
{
    Value_40 = 40
}
