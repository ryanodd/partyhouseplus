var _xview = camera_get_view_x(view_get_camera(0));
var _yview = camera_get_view_y(view_get_camera(0));

switch (currZone)
{
    case UnknownEnum.Value_0:
        with (o24_ePlant)
        {
            if (!scrOnScreenDefined(_xview, _yview, 32))
            {
                t = 60;
                state = 0;
            }
            else if (activeState != STATE_INACTIVE)
            {
            }
            else
            {
                activeState = STATE_ACTIVE;
            }
        }
        
        with (o24_eTroll)
        {
            if (activeState != STATE_INACTIVE)
                continue;
            
            if (!scrOnScreenDefined(_xview, _yview, 0))
                continue;
            
            activeState = STATE_ACTIVE;
        }
        
        break;
    
    case UnknownEnum.Value_1:
        with (o24_eSpewer)
        {
            if (!scrOnScreenDefined(_xview, _yview, 8))
            {
                image_index = 0;
                step = 0;
                t = 30;
                state = 0;
            }
            else
            {
                hasBeenInView = true;
            }
        }
        
        break;
    
    case UnknownEnum.Value_2:
        with (o24_eFrogBig)
        {
            if (state == 30)
            {
                if (activeState == STATE_INACTIVE)
                {
                    if (scrOnScreenDefined(_xview, _yview, 24))
                        activeState = STATE_ACTIVE;
                }
                
                if (!scrOnScreenDefined(_xview, _yview, -24))
                    continue;
                
                xsp = 1;
                ysp = -3.55;
                image_index = 1;
                state = 10;
            }
            else if (!scrOnScreenDefined(_xview, _yview, 32))
            {
                instance_destroy();
            }
        }
        
        with (o24_eBrute)
        {
            if (activeState != STATE_INACTIVE)
                continue;
            
            if (!scrOnScreenDefined(_xview, _yview, 80))
                continue;
            
            activeState = STATE_ACTIVE;
        }
        
        break;
    
    case UnknownEnum.Value_3:
        with (o24_eBat)
        {
            if (activeState != STATE_INACTIVE)
                continue;
            
            if (!scrOnScreenDefined(_xview, _yview, 24))
                continue;
            
            activeState = STATE_ACTIVE;
        }
        
        with (o24_eBounce)
        {
            if (activeState != STATE_INACTIVE)
            {
                if ((face == -1 && x < (_xview - 16)) || (face == 1 && x > (_xview + 384 + 16)) || y > (_yview + 216 + 16))
                    instance_destroy();
            }
            else if (!scrOnScreenDefined(_xview, _yview, 16))
            {
            }
            else
            {
                with (o24_Mas)
                {
                    scrSfx(soundEnemyLandHard, 80);
                    tScreenShake = 10;
                }
                
                activeState = STATE_ACTIVE;
                
                if (x > (_xview + 192))
                    face = -1;
            }
        }
        
        break;
    
    case UnknownEnum.Value_4:
        with (o24_ePlant)
        {
            if (!scrOnScreenDefined(_xview, _yview, 32))
            {
                t = 60;
                state = 0;
            }
            else if (activeState != STATE_INACTIVE)
            {
            }
            else
            {
                activeState = STATE_ACTIVE;
            }
        }
        
        with (o24_eFish)
        {
            if (activeState != STATE_INACTIVE)
                continue;
            
            if (!scrOnScreenDefined(_xview, _yview, 16))
                continue;
            
            activeState = STATE_ACTIVE;
        }
        
        with (o24_ePatroid)
        {
            if (activeState != STATE_INACTIVE)
                continue;
            
            if (!scrOnScreenDefined(_xview, _yview, 24))
                continue;
            
            activeState = STATE_ACTIVE;
        }
        
        with (o24_eSnip)
        {
            if (activeState != STATE_INACTIVE)
                continue;
            
            if (scrOnScreenDefined(_xview, _yview, 24))
                activeState = STATE_ACTIVE;
        }
        
        with (o24_eSpirit)
        {
            if (activeState != STATE_INACTIVE)
            {
                if (!hasBeenInView && scrOnScreenDefined(_xview, _yview, -32))
                    hasBeenInView = true;
            }
            else if (!scrOnScreenDefined(_xview, _yview, 40))
            {
            }
            else
            {
                activeState = STATE_ACTIVE;
                
                if (extraSpawn)
                {
                    var _buddy;
                    
                    if (x < (_xview + 192))
                        _buddy = instance_create(_xview + 384 + 32, y, o24_eSpirit);
                    else
                        _buddy = instance_create(_xview - 32, y, o24_eSpirit);
                    
                    with (_buddy)
                    {
                        activeState = STATE_ACTIVE;
                        visible = true;
                    }
                }
            }
        }
        
        break;
    
    case UnknownEnum.Value_5:
        with (o24_eDripper)
        {
            if (activeState != STATE_INACTIVE)
            {
                if (!scrOnScreenDefined(_xview, _yview, 32))
                    instance_destroy();
            }
            else if (!scrOnScreenDefined(_xview, _yview, 24))
            {
            }
            else
            {
                activeState = STATE_ACTIVE;
            }
        }
        
        with (o24_eBrute)
        {
            if (activeState != STATE_INACTIVE)
                continue;
            
            if (!scrOnScreenDefined(_xview, _yview, 80))
                continue;
            
            activeState = STATE_ACTIVE;
        }
        
        with (o24_eSpirit)
        {
            if (activeState != STATE_INACTIVE)
            {
                if (!hasBeenInView && scrOnScreenDefined(_xview, _yview, -32))
                    hasBeenInView = true;
            }
            else if (!scrOnScreenDefined(_xview, _yview, 40))
            {
            }
            else
            {
                activeState = STATE_ACTIVE;
                
                if (extraSpawn)
                {
                    var _buddy;
                    
                    if (x < (_xview + 192))
                        _buddy = instance_create(_xview + 384 + 32, y, o24_eSpirit);
                    else
                        _buddy = instance_create(_xview - 32, y, o24_eSpirit);
                    
                    with (_buddy)
                    {
                        activeState = STATE_ACTIVE;
                        visible = true;
                    }
                }
            }
        }
        
        break;
    
    case UnknownEnum.Value_8:
        with (o24_ePlant)
        {
            if (!scrOnScreenDefined(_xview, _yview, 32))
            {
                t = 60;
                state = 0;
            }
            else if (activeState != STATE_INACTIVE)
            {
            }
            else
            {
                activeState = STATE_ACTIVE;
            }
        }
        
        with (o24_eWinger)
        {
            if (activeState != STATE_INACTIVE)
                continue;
            
            if (!scrOnScreenDefined(_xview, _yview, 40))
                continue;
            
            activeState = STATE_ACTIVE;
        }
        
        break;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_8 = 8
}
