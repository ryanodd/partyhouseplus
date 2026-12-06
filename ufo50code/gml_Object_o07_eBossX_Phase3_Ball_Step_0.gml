if (scr07_CheckEnemyFreeze(true, true, false))
    exit;

event_inherited();

with (o07_eBossX_Phase3)
{
    if (state == UnknownEnum.Value_m99)
        exit;
}

switch (state)
{
    case 0:
        hspd = 0;
        vspd = 0;
        moveCountMax = 60;
        var _shootStraight = 1;
        
        with (o07_eBossX_Phase3_Head)
        {
            if (state == 2 && instance_number(other.object_index) > 1)
                _shootStraight = 0.5;
        }
        
        if (moveCount-- <= 0)
        {
            if (instance_exists(o07_Player) && _shootStraight == 1)
            {
                if (instance_number(o07__EnemyShot) < 5)
                {
                    with (o07__Game)
                        scrSfx(soundEnemySlowshot, 40, false, false);
                    
                    var obj = instance_create(x, y, o07__EnemyShot);
                    obj.direction = point_direction(obj.x, obj.y * _shootStraight, o07_Player.x, o07_Player.y * _shootStraight);
                    obj.speed = 1;
                    obj.sprite_index = s07_eShotSlow;
                }
                
                with (object_index)
                {
                    if (id != other.id)
                        moveCount += 40;
                }
            }
            else if (_shootStraight == 0.5)
            {
                if ((instance_number(o07_eGravEater) + instance_number(o07_eGravEater2)) < 6)
                {
                    var _spawnType = o07_eGravEater;
                    
                    if (o07_eBossX_Phase3.flip)
                        _spawnType = o07_eGravEater2;
                    
                    if (collision_circle(x, y, 24, o07_eGravEater, 1, 1) == -4 && collision_circle(x, y, 24, o07_eGravEater2, 1, 1) == -4)
                    {
                        with (instance_create(x, y, _spawnType))
                        {
                            direction = point_direction(x, y * _shootStraight, o07_Player.x, o07_Player.y * _shootStraight);
                            speed = scrRandomRange(2, 5);
                            
                            with (o07_EnemyRespawner)
                            {
                                if (owner == other.id)
                                    instance_destroy();
                            }
                        }
                    }
                }
                else
                {
                    o07_eBossX_Phase3.moveCount += 50;
                }
            }
            
            moveCount = moveCountMax;
        }
        
        break;
    
    case 1:
        maxHP = 200;
        hp = min(hp + 1, maxHP);
        
        if (hspd == 0 || vspd == 0)
        {
            hspd = lengthdir_x(1, point_direction(x, y, o07_Player.x, o07_Player.y));
            vspd = lengthdir_y(1, point_direction(x, y, o07_Player.x, o07_Player.y));
        }
        
        if (!place_meeting(x + hspd, y, obj_floor))
        {
            x += hspd;
        }
        else
        {
            vspd = 0;
            hspd *= -1;
        }
        
        if (!place_meeting(x, y + vspd, obj_floor))
        {
            y += vspd;
        }
        else
        {
            hspd = 0;
            vspd *= -1;
        }
        
        break;
}

dist = point_distance(o07_Player.x, o07_Player.y, x, y);

enum UnknownEnum
{
    Value_m99 = -99
}
