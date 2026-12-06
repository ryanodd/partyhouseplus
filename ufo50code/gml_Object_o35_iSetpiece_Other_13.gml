var _foundSomething = false;
var _allSetpieces = o35_Game.floorSetpiece;

if ((_allSetpieces.searchTimes > 1 && (array_length(_allSetpieces.mobContains) == 0 && array_length(_allSetpieces.itmContains) == 0)) || scrChoose(true, false))
{
    var _okay = false;
    var _dname = "NONE";
    
    if (!(_allSetpieces.exitDirs & 1))
    {
        with (o35_iSetpiece)
        {
            if (o35_Game.map[ox - 1][oy] == "0" || o35_Game.map[ox - 1][oy] == "8")
                _okay = true;
        }
        
        if (_okay)
        {
            _allSetpieces.exitDirs += 1;
            _dname = scrString("setpiece_dirname_w");
            _allSetpieces.exitCount++;
        }
    }
    
    if (!_okay && !(_allSetpieces.exitDirs & 2))
    {
        with (o35_iSetpiece)
        {
            if (o35_Game.map[ox][oy + 1] == "0" || o35_Game.map[ox][oy + 1] == "8")
                _okay = true;
        }
        
        if (_okay)
        {
            _allSetpieces.exitDirs += 2;
            _dname = scrString("setpiece_dirname_s");
            _allSetpieces.exitCount++;
        }
    }
    
    if (!_okay && !(_allSetpieces.exitDirs & 4))
    {
        with (o35_iSetpiece)
        {
            if (o35_Game.map[ox + 1][oy] == "0" || o35_Game.map[ox + 1][oy] == "8")
                _okay = true;
        }
        
        if (_okay)
        {
            _allSetpieces.exitDirs += 4;
            _dname = scrString("setpiece_dirname_e");
            _allSetpieces.exitCount++;
        }
    }
    
    if (!_okay && !(_allSetpieces.exitDirs & 8))
    {
        with (o35_iSetpiece)
        {
            if (o35_Game.map[ox][oy - 1] == "0" || o35_Game.map[ox][oy - 1] == "8")
                _okay = true;
        }
        
        if (_okay)
        {
            _allSetpieces.exitDirs += 8;
            _dname = scrString("setpiece_dirname_n");
            _allSetpieces.exitCount++;
        }
    }
    
    if (_okay)
    {
        scrDrawTextBoxStringFormat(global.g35_tx, global.g35_ty, 240, -1, -10, "setpiece_find_exit", _dname);
        _foundSomething = true;
    }
}

if (!_foundSomething && (array_length(_allSetpieces.mobContains) != 0 || array_length(_allSetpieces.itmContains) != 0))
{
    if (array_length(_allSetpieces.mobContains) > 0 && (scrIRandom(10) <= 5 || array_length(_allSetpieces.itmContains) == 0))
    {
        var mob = array_shift(_allSetpieces.mobContains);
        scr35_StartCombat(mob, 0);
        o35_Game.fightReward = -1;
        scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "setpiece_find_fight");
    }
    else if (array_length(_allSetpieces.itmContains) > 0)
    {
        var itm = array_shift(_allSetpieces.itmContains);
        var _inv = ds_map_find_value(o35_Game.myInventory, "ITEM_LIST");
        var _traits = scr35_EquipmentTraits(itm);
        
        if (scr35_PlayerHasItem(itm, 1, 1))
        {
            scrDrawTextBoxStringFormat(global.g35_tx, global.g35_ty, 240, -1, -10, "setpiece_find_item", _traits[0]);
            
            if (itm == UnknownEnum.Value_11)
            {
                with (o35_Game)
                    scrSfx(soundSecret, 70, false);
                
                muteBGM();
                o35_Game.stageCount = 120;
                o35_Game.secret1 = 1;
                scrSaveGame(0);
            }
        }
        else
        {
            array_push(_allSetpieces.itmContains, itm);
            var _str1 = scrStringFormatExt("setpiece_find_item", 26, 3, _traits[0]);
            var _str2 = scrStringFormatExt("inventory_full", 26, 3);
            scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, max(scrDrawTextBoxGetHeight(_str1, 32, 16, 3), scrDrawTextBoxGetHeight(_str2, 32, 16, 3)), -10, _str1[0], _str1[1], _str1[2], _str2[0], _str2[1], _str2[2]);
        }
    }
    
    _foundSomething = true;
}

if (!_foundSomething && array_length(_allSetpieces.mobContains) == 0 && array_length(_allSetpieces.itmContains) == 0 && _allSetpieces.exitCount == instance_number(o35_iSetpiece))
{
    scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "setpiece_find_all");
    _allSetpieces.canSearch = false;
    _foundSomething = true;
}
else if (!_foundSomething)
{
    scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "setpiece_find_nothing");
}
else
{
    _allSetpieces.searchFound++;
}

_allSetpieces.searchTimes++;

enum UnknownEnum
{
    Value_11 = 11
}
