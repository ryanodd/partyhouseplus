if (o10_Game.boss != -4 || global.g10_bosslightExists)
{
    generalTimer++;
    
    if ((generalTimer % 2) == 0)
        visible = !visible;
    
    exit;
}

visible = true;
var _gathering = false;

if (canGather)
{
    with (o10_Egg)
    {
        if ((dropped >= 0 && scrOnScreenEx(0)) || dropped < -99)
        {
            dropped = -100;
            _gathering = true;
            canMove = false;
            orbit_x = lerp(x, other.x - 8, 0.2);
            orbit_y = lerp(y, other.y + 24, 0.2);
            orbit_dist = 0;
            xVel = 0;
            yVel = 0;
            
            if (!global.textboxExists)
            {
                collectedNum = lerp(collectedNum, 0.1, 0.2);
                orbit_angle += (32 - (collectedNum * 2));
                
                if (collectedNum <= 0.2)
                {
                    visible = false;
                    collected = 2;
                    dropped = -5;
                    x = -16;
                    y = -16;
                }
            }
            else
            {
                collectedNum = 16;
                dropped = -100;
            }
        }
    }
}

if (!_gathering)
    canGather = false;

depth = 200;

if (global.textboxExists)
    exit;

if (oPlayer.x < x)
    image_xscale = -1;
else
    image_xscale = 1;

var _clearDialogue = false;

if (scrDistToPlayer() < 64 && !global.g10_playerIsDead)
{
    switch (dialog_moment)
    {
        case -2:
            break;
        
        case -1:
            lastCollected = 0;
            break;
        
        case 0:
            scrSfx(sfx_speak05, 80);
            
            if (o10_Game.collectedEggs >= 20)
            {
                dialog_moment = -2;
                scrDrawTextBoxStringOpened(48, 8, 288, 64, -1000, "mermom_intro_1");
                _clearDialogue = true;
            }
            else
            {
                dialog_moment = 1;
                scrDrawTextBoxStringOpened(48, 8, 288, 64, -1000, "mermom_intro_1");
                _clearDialogue = true;
            }
            
            break;
        
        case 1:
            dialog_moment = 2;
            scrDrawTextBoxStringOpened(48, 8, 288, 64, -1000, "mermom_intro_2");
            _clearDialogue = true;
            break;
        
        case 2:
            canGather = true;
            dialog_moment = -1;
            var _has_egg = false;
            _eggcount = o10_Game.collectedEggs;
            var _k = 0;
            var _t = 0;
            
            while (scr10_PlayerCarryingItem(UnknownEnum.Value_14))
            {
                with (o10_Player)
                {
                    for (var i = 0; i < array_length(o10_Game.carry); i++)
                    {
                        var _item = o10_Game.carry[i];
                        
                        if (_item.item_type == UnknownEnum.Value_14)
                        {
                            var _item_id = _item.item_id;
                            o10_Game.collectedEggs = min(o10_Game.collectedEggs + 1, 20);
                            toDrop = i;
                            event_user(2);
                            i = 0;
                            o10_Game.itemsCollected[_item_id] = 2;
                        }
                        
                        _has_egg = true;
                    }
                }
            }
            
            with (o10_Egg)
            {
                if (dropped > 0)
                {
                    collectedNum = _t;
                    _t += 1;
                }
            }
            
            with (o10_Egg)
            {
                if (dropped > 0)
                {
                    dropped = -100;
                    orbit_angle = _k * (360 / _t);
                    _k += 1;
                }
            }
            
            o10_Game.eggStored = 0;
            
            if (_has_egg)
            {
                scrSfx(sfx_speak05, 80);
                scrDrawTextBoxStringOpened(48, 8, 288, 64, -1000, "mermom_thanks");
                _clearDialogue = true;
                
                if ((o10_Game.collectedEggs div 5) > (_eggcount div 5))
                    dialog_moment = 3;
            }
            else if ((o10_Game.collectedEggs div 5) > (instance_number(o10_pOption) * 5))
            {
                dialog_moment = 5;
                _eggcount = instance_number(o10_pOption) * 5;
            }
            else if (o10_Game.collectedEggs >= 20)
            {
                dialog_moment = -2;
                scrDrawTextBoxStringOpened(48, 8, 288, 64, -1000, "mermom_complete");
            }
            
            break;
        
        case 3:
            scrSfx(sfx_speak05, 80);
            dialog_moment = 4;
            scrDrawTextBoxStringOpened(48, 8, 288, 64, -1000, "mermom_recruit_1");
            _clearDialogue = true;
            break;
        
        case 4:
            dialog_moment = -1;
            scrDrawTextBoxStringOpened(48, 8, 288, 64, -1000, "mermom_recruit_2");
            _clearDialogue = true;
            var _joinedby = (o10_Game.collectedEggs div 5) - instance_number(o10_pOption);
            
            repeat (_joinedby)
            {
                with (instance_create(x, y, o10_pOption))
                {
                    optionType = instance_number(o10_pOption) % 2;
                    followLerp = 0;
                }
            }
            
            break;
        
        case 5:
            scrSfx(sfx_speak05, 80);
            dialog_moment = 4;
            scrDrawTextBoxStringOpened(48, 8, 288, 64, -1000, "mermom_return");
            _clearDialogue = true;
            break;
    }
    
    if (global.textboxExists)
    {
        with (oPlayer)
        {
            xVel = 0;
            yVel = 0;
            dashTime = 0;
            dashing = false;
        }
    }
}
else if (dialog_moment != 0 && dialog_moment != -2)
{
    dialog_moment = 2;
}

if (_clearDialogue)
{
    ds_queue_clear(o10_Game.dialog_queue);
    o10_Game.dialog_curr[0] = "";
    o10_Game.dialog_curr[1] = "";
}

enum UnknownEnum
{
    Value_14 = 14
}
