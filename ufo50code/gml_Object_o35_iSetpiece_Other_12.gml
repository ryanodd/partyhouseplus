var _allSetpieces = o35_Game.floorSetpiece;

switch (setpieceID)
{
    case 0:
        roomName = scrString("setpiece_statue_name");
        break;
    
    case 1:
        roomName = scrString("setpiece_hive_name");
        break;
    
    case 2:
        roomName = scrString("setpiece_void_name");
        _allSetpieces.exitDirs = 15;
        _allSetpieces.exitCount = instance_number(o35_iSetpiece);
        break;
}

if (doCreate)
{
    switch (setpieceID)
    {
        case 0:
            roomLook[0] = "setpiece_statue_examine_without";
            roomLook[1] = "setpiece_statue_examine_entered";
            roomLook[2] = "setpiece_statue_examine_within";
            setpieceFrame = 0;
            break;
        
        case 1:
            roomLook[0] = "setpiece_hive_examine_without";
            roomLook[1] = "setpiece_hive_examine_entered";
            roomLook[2] = "setpiece_hive_examine_within";
            setpieceFrame = 1;
            break;
        
        case 2:
            roomLook[0] = "setpiece_void_examine_without";
            roomLook[1] = "setpiece_void_examine_entered";
            roomLook[2] = "setpiece_void_examine_within";
            setpieceFrame = 2;
    }
    
    doCreate = false;
}

if (_allSetpieces.doCreate)
{
    _allSetpieces.exitAngle = 0;
    _allSetpieces.exitCount = 1;
    _allSetpieces.exitDirs = 0;
    _allSetpieces.canSearch = true;
    _allSetpieces.searchTimes = 0;
    _allSetpieces.searchFound = 0;
    _allSetpieces.fightChance = 20;
    _allSetpieces.findChance = 50;
    _allSetpieces.mobContains = [];
    _allSetpieces.itmContains = [];
    
    switch (setpieceID)
    {
        case 0:
            _allSetpieces.mobContains = array_shuffle([[[2, o35_eOrc, o35_eOrc], [0]], [[2, scrChoose(o35_eSlime, o35_eOrc), o35_eLizard], [0]], [[2, o35_eSkeleton, o35_eRat], [0]], [[1, scrChoose(o35_eOrc, o35_eSkeleton), scrChoose(o35_eOrc, o35_eSkeleton)], [2, scrChoose(o35_eRat, o35_eSlime), scrChoose(o35_eRat, o35_eSlime)]]]);
            _allSetpieces.itmContains = array_shuffle([UnknownEnum.Value_44, UnknownEnum.Value_41, UnknownEnum.Value_36, UnknownEnum.Value_43]);
            array_push(_allSetpieces.itmContains, UnknownEnum.Value_11);
            break;
        
        case 1:
            _allSetpieces.mobContains = array_shuffle([[[2, o35_eFormid, o35_eFormid], [0]], [[2, scrChoose(o35_eLizard, o35_eShroom), o35_eLizard], [0]], [[2, o35_eLizard, o35_eLizard], [1, scrChoose(o35_eShroom, o35_eFormid)]], [[2, scrChoose(o35_eFormid, o35_eLizard), scrChoose(o35_eFormid, o35_eLizard)], [2, scrChoose(o35_eEgg, o35_eLarva), scrChoose(o35_eEgg, o35_eLarva)]]]);
            _allSetpieces.itmContains = array_shuffle([UnknownEnum.Value_43, UnknownEnum.Value_43, UnknownEnum.Value_47, UnknownEnum.Value_41]);
            array_push(_allSetpieces.itmContains, UnknownEnum.Value_51);
            break;
        
        case 2:
            _allSetpieces.mobContains = [[[2, o35_eSkeleton, o35_eSkeleton], [0]], [[2, scrChoose(o35_eNaga, o35_eJester), o35_eSkeleton], [0]], [[2, o35_eSkeleton, o35_eSkeleton], [1, scrChoose(o35_eNaga, o35_eBehandler)]], [[1, scrChoose(o35_eSkeleton, o35_eJester)], [2, scrChoose(o35_eSkeleton, o35_eJester), scrChoose(o35_eSkeleton, o35_eJester)]]];
            _allSetpieces.itmContains = array_shuffle([UnknownEnum.Value_38, UnknownEnum.Value_37, UnknownEnum.Value_37, UnknownEnum.Value_34]);
            break;
    }
    
    _allSetpieces.doCreate = false;
}

var _k = 0;
interactOutside = -1;
interactOutside[_k] = scrStringFormat(scrString("setpiece_examine_without"), roomName);
interactInside = -1;

if (canExamine)
{
    interactInside[_k] = scrString("setpiece_examine_within");
    _k++;
}

if (_allSetpieces.canSearch)
{
    interactInside[_k] = scrString("setpiece_search");
    _k++;
}

if (_allSetpieces.exitDirs & 8)
{
    interactInside[_k] = scrString("setpiece_exit_n");
    _k++;
}

if (_allSetpieces.exitDirs & 2)
{
    interactInside[_k] = scrString("setpiece_exit_s");
    _k++;
}

if (_allSetpieces.exitDirs & 4)
{
    interactInside[_k] = scrString("setpiece_exit_e");
    _k++;
}

if (_allSetpieces.exitDirs & 1)
{
    interactInside[_k] = scrString("setpiece_exit_w");
    _k++;
}

enum UnknownEnum
{
    Value_11 = 11,
    Value_34 = 34,
    Value_36 = 36,
    Value_37,
    Value_38,
    Value_41 = 41,
    Value_43 = 43,
    Value_44,
    Value_47 = 47,
    Value_51 = 51
}
