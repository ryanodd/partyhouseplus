function scr35_EnemyGetAttackTraits(arg0)
{
    var _hit = arg0;
    
    if (ds_list_size(attackTraits) > 0)
    {
        var _f = ds_list_find_value(attackTraits, attackCurr);
        
        for (var _i = 0; _i < array_length(_f); _i++)
        {
            var _cont = false;
            
            switch (_f[_i])
            {
                case "double":
                    _hit.attackPow *= 2;
                    _cont = true;
                    break;
                
                case "blockbreak":
                    _hit.canBeBlocked = false;
                    _cont = true;
                    break;
                
                case "quake":
                    o35_Background.y += 16;
                    _cont = true;
                    break;
                
                case "targetposy":
                    _hit.y = 215;
                    _cont = true;
                    break;
                
                case "visfalse":
                    _hit.visible = false;
                    _cont = true;
                    break;
            }
            
            if (_cont)
                continue;
            
            var _sep = string_pos(",", _f[_i]);
            var _val = string_copy(_f[_i], _sep + 1, string_length(_f[_i]) - _sep);
            
            if (string_pos("movetype", _f[_i]))
            {
                _hit.moveType = real(_val);
            }
            else if (string_pos("startuptime", _f[_i]))
            {
                _hit.alarm[0] = real(_val);
            }
            else if (string_pos("duration", _f[_i]))
            {
                _hit.alarm[1] = real(_val);
            }
            else if (string_pos("xforce", _f[_i]))
            {
                _hit.xForce = real(_val);
            }
            else if (string_pos("yforce", _f[_i]))
            {
                _hit.yForce = real(_val);
            }
            else if (string_pos("xacc", _f[_i]))
            {
                _hit.xAcc = real(_val);
            }
            else if (string_pos("yacc", _f[_i]))
            {
                _hit.yAcc = real(_val);
            }
            else if (string_pos("hspeed", _f[_i]))
            {
                _hit.hspeed = real(_val);
            }
            else if (string_pos("vspeed", _f[_i]))
            {
                _hit.vspeed = real(_val);
            }
            else if (string_pos("xoffset", _f[_i]))
            {
                _hit.x += real(_val);
            }
            else if (string_pos("yoffset", _f[_i]))
            {
                _hit.y += real(_val);
            }
            else if (string_pos("homing", _f[_i]))
            {
                _hit.isHoming = real(_val);
            }
            else if (string_pos("rain", _f[_i]))
            {
                var _k = 0;
                _hit.y = -64 - (64 * _k);
                
                repeat (real(_val) - 1)
                {
                    _k++;
                    
                    with (instance_create(scrIRandomRange(112, 272), -64, o35_eProjectile))
                    {
                        y = -64 - (64 * _k);
                        moveType = _hit.moveType;
                        xForce = _hit.xForce;
                        xAcc = _hit.xAcc;
                        yForce = _hit.yForce;
                        yAcc = _hit.yAcc;
                        alarm[1] = _hit.alarm[1] + (64 * _k);
                        sprite_index = _hit.sprite_index;
                    }
                }
            }
        }
    }
}
