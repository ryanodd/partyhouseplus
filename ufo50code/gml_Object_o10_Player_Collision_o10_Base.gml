if (global.g10_playerIsDead)
    exit;

if (global.g10_bosslightExists)
    exit;

if (o10_Game.postBossTransition)
{
    skipFrame = 0;
    state = 100;
}

if (skipFrame < -10)
{
    skipFrame = -20;
    exit;
}

var base = other.id;
var _exitBase = false;
var _textBoxShown = global.textboxExists;

if (_textBoxShown)
{
    if (o10_Game.currFuel < (o10_Game.fuelMax - 1))
    {
        o10_Game.currFuel = min(o10_Game.currFuel + 100, o10_Game.fuelMax - 1);
        exit;
    }
    
    if (o10_Game.fuelTanks < o10_Game.fuelTanksMax)
    {
        o10_Game.currFuel = 20;
        o10_Game.fuelTanks++;
        exit;
    }
    
    o10_Game.currFuel = o10_Game.fuelMax;
}

if ((y <= (base.y + 12) || state == 100) && !_textBoxShown)
{
    if (o10_Game.currFuel < o10_Game.fuelMax || o10_Game.fuelTanks < o10_Game.fuelTanksMax)
    {
        with (o10_Game)
        {
            muteBGM();
            scrSfx(sfx_powerup00, 80);
            tBgm = 120;
            bgmTrig = false;
            bgmState = BGM_STATE_OFF;
            fuelTanks = fuelTanksMax;
            currFuel = fuelMax;
            currArmor = armorSys;
            returnTrips++;
        }
        
        scrDrawTextBoxString(48, 120, 288, 48, -1000, "sub_refuel");
        state = 100;
        dashing = 0;
        dashTime = 0;
        yVel = 0;
        xVel = 0;
        y = base.y + 12;
        x = base.x + 16;
        image_speed = 0;
        
        if (!firstTextBox)
        {
            for (var i = 0; i < 300; i++)
            {
                if (o10_Game.itemsCollected[i] == 3)
                    o10_Game.itemsCollected[i] = 0;
            }
            
            firstTextBox = true;
        }
    }
    else if (state == 100)
    {
        ds_queue_clear(o10_Game.dialog_queue);
        o10_Game.dialog_curr[0] = "";
        o10_Game.dialog_curr[1] = "";
        o10_Game.menuSoundTrig = false;
        
        with (oFX_TimedSprite)
            instance_destroy();
        
        y = base.y + 12;
        x = base.x + 16;
        xVel = 0;
        yVel = 0;
        state++;
    }
    else if (state == 102)
    {
        if (o10_Game.state != 2)
            state++;
    }
    else
    {
        state = 103;
        var _item = array_pop(o10_Game.carry);
        var _message = undefined;
        
        if (!is_undefined(_item))
        {
            if (_item.item_type != UnknownEnum.Value_13)
                scrSfx(sfx_special04b, 80);
            
            switch (_item.item_type)
            {
                case UnknownEnum.Value_1:
                    _message = scrString("sub_fuel_upgrade");
                    var _ftp = o10_Game.fuelTanksMax;
                    o10_Game.fuelTanks = min(o10_Game.fuelTanksMax + 1, 24);
                    o10_Game.fuelTanksMax = min(o10_Game.fuelTanksMax + 1, 24);
                    o10_Game.fuelTanksLerp = o10_Game.fuelTanksMax;
                    o10_Game.currFuelLerp = o10_Game.fuelMax;
                    
                    if (o10_Game.fuelTanksMax > 9 && _ftp <= 9)
                    {
                        o10_Game.storyCurr = UnknownEnum.Value_2;
                        o10_Game.postStoryTransition = 3;
                    }
                    
                    if (o10_Game.fuelTanksMax > 16 && _ftp <= 16)
                    {
                        o10_Game.storyCurr = UnknownEnum.Value_3;
                        o10_Game.postStoryTransition = 3;
                    }
                    
                    break;
                
                case UnknownEnum.Value_2:
                    _message = scrString("sub_torp_upgrade");
                    o10_Game.torpRange = min(o10_Game.torpRange + 1, 20);
                    break;
                
                case UnknownEnum.Value_3:
                    _message = scrString("sub_missile_upgrade");
                    o10_Game.has_missileSys = true;
                    o10_Game.storyCurr = UnknownEnum.Value_5;
                    o10_Game.postStoryTransition = 3;
                    break;
                
                case UnknownEnum.Value_4:
                    _message = scrString("sub_radar_upgrade");
                    o10_Game.has_radarSys = true;
                    break;
                
                case UnknownEnum.Value_5:
                    _message = scrString("sub_buster_upgrade");
                    o10_Game.has_busterSys = true;
                    o10_Game.storyCurr = UnknownEnum.Value_4;
                    o10_Game.postStoryTransition = 3;
                    break;
                
                case UnknownEnum.Value_6:
                    _message = scrString("sub_charge_upgrade");
                    o10_Game.has_chargeSys = true;
                    o10_Game.storyCurr = UnknownEnum.Value_7;
                    o10_Game.postStoryTransition = 3;
                    break;
                
                case UnknownEnum.Value_7:
                    _message = scrString("sub_fueleff_upgrade");
                    o10_Game.has_fuelSys = true;
                    break;
                
                case UnknownEnum.Value_8:
                    _message = scrString("sub_armor_upgrade");
                    o10_Game.has_armorSys = true;
                    break;
                
                case UnknownEnum.Value_10:
                    _message = scrString("sub_light_upgrade");
                    o10_Game.has_lightSys = true;
                    break;
                
                case UnknownEnum.Value_11:
                    _message = scrString("sub_drill_upgrade");
                    o10_Game.has_drillSys = true;
                    o10_Game.storyCurr = UnknownEnum.Value_6;
                    o10_Game.postStoryTransition = 3;
                    break;
                
                case UnknownEnum.Value_9:
                    _message = scrString("sub_boost_upgrade");
                    o10_Game.has_boostSys = true;
                    break;
                
                case UnknownEnum.Value_12:
                    _message = scrString("sub_aim_upgrade");
                    o10_Game.has_aimSys = true;
                    break;
                
                case UnknownEnum.Value_14:
                    _item.x = x;
                    _item.y = y;
                    array_push(o10_Game.eggTempArea, _item);
                    break;
                
                case UnknownEnum.Value_13:
                    break;
            }
            
            if (_item.item_id > -1)
                o10_Game.itemsCollected[_item.item_id] = 2;
        }
        
        if (is_undefined(_message) && array_length(o10_Game.carry) == 0 && !global.textboxExists && o10_Game.eggStored != array_length(o10_Game.eggTempArea))
        {
            if (o10_Game.eggStored > array_length(o10_Game.eggTempArea))
                _message = scrString("sub_egg_lost");
            else
                _message = scrString("sub_egg_nobase");
            
            o10_Game.eggStored = array_length(o10_Game.eggTempArea);
        }
        
        if (!is_undefined(_message))
        {
            if (firstTextBox)
            {
                scrDrawTextBoxOpenedExSplit(48, 120, 288, 48, -1000, _message, 32, 2);
                firstTextBox = true;
            }
            else
            {
                scrDrawTextBoxExSplit(48, 120, 288, 48, -1000, _message, 32, 2);
            }
        }
        
        if (array_length(o10_Game.carry) == 0 && !global.textboxExists)
            _exitBase = true;
    }
}

if (_exitBase)
{
    state = 102;
    
    if (!instance_exists(o10_hudPortrait))
        instance_create(camera_get_view_x(view_get_camera(0)) + 56, camera_get_view_y(view_get_camera(0)) + 80, o10_hudPortrait);
    
    with (o10_Game)
    {
        base_delay_frame = true;
        state = 2;
    }
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7,
    Value_8,
    Value_9,
    Value_10,
    Value_11,
    Value_12,
    Value_13,
    Value_14
}
