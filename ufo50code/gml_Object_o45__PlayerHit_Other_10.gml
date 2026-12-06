if (!verify(o45__pAsimov))
    exit;

with (o45_aCat)
{
    if (point_distance(x, y, other.x, other.y) < 16)
    {
        fearful = true;
        hspd = -sign(other.x - x);
    }
}

if (place_meeting(x, y, o45__EnemyMoveable))
{
    var _list = ds_list_create();
    var _count = instance_place_list(x, y, o45__EnemyMoveable, _list, false);
    
    for (var i = 0; i < _count; i++)
    {
        var _enemy = ds_list_find_value(_list, i);
        
        if (!verify(_enemy))
            continue;
        
        if (_enemy.damage < 0 || _enemy.struckByAttackIndex == attackIndex || _enemy.hp <= 0 || _enemy.blink != 0)
            continue;
        
        with (_enemy)
        {
            struckByAttackIndex = other.attackIndex;
            hp--;
            
            if (hp > 0)
            {
                with (o45__Game)
                    scrSfx(soundEnemyDamage, 50, false, false);
                
                blink = 10;
                alarm[9] = 30;
                alarm[11] = 1;
                var _knockback = true;
                
                if (object_index == o45_ePyrat || object_index == o45_eDoctor || object_index == o45_as_eRoller)
                {
                    _knockback = false;
                    
                    if (other.sprite_index == s45_pAsimovDouken)
                        blink = 30;
                }
                
                if (_knockback)
                {
                    if (object_index == o45_as_Snowmobile)
                    {
                        hspd = -sign(o45__pAsimov.x - x);
                        faceLeft = sign(o45__pAsimov.x - x) == 1;
                    }
                    else
                    {
                        hspd = -sign(o45__pAsimov.x - x) * 0.5;
                        vspd = -2;
                    }
                }
                
                image_index = 0;
                reloadCount += 10;
                
                if (object_index != o45_ePyrat && object_index != o45_eDoctor)
                {
                    state = 0;
                    stunned = true;
                }
                else if (other.object_index == o45_pAsimovDouken)
                {
                    other.alarm[0] = min(other.alarm[0], 30);
                }
            }
            else
            {
                var _type = object_index;
                
                with (o45__Game)
                {
                    if (_type == o45_eRat)
                        scrSfx(soundRatDie, 55, false, false);
                    else if (_type == o45_ePyrat)
                        scrSfx(soundPyratDie, 80, false, false);
                    else if (_type == o45_eDoctor)
                        scrSfx(soundDoctorDie, 80, false, false);
                    else
                        scrSfx(soundEnemyDie, 55, false, false);
                }
                
                if (worth > 0)
                    scr45_GainScore(0, worth, x, y);
                
                image_index = 0;
                stunned = true;
                on_ground = false;
                
                if (o45__pAsimov.x < x)
                    hspd = 2;
                else
                    hspd = -2;
                
                vspd = -4;
            }
        }
        
        instance_create(_enemy.x, y, oFX_Pow);
    }
    
    ds_list_destroy(_list);
}

var _barrel = instance_place(x, y, o45__PlayerBarrel);

if (verify(_barrel))
{
    if (abs(_barrel.hspeed) < 6)
    {
        if (o45__pAsimov.x < x)
            _barrel.hspeed = 6;
        else
            _barrel.hspeed = -6;
        
        _barrel.vspeed = -1;
        instance_create(x, y, oFX_Pow);
    }
}

var _crate = instance_place(x, y, o45_BreakCrate);

if (verify(_crate))
{
    with (_crate)
        event_user(0);
    
    instance_create(x, y, oFX_Pow);
    instance_destroy();
}

var _grenade = instance_place(x, y, o45_eGrenade);

if (verify(_grenade))
{
    if (o45__pAsimov.x < x && _grenade.hspeed < 0)
    {
        with (o45__Game)
            scrSfx(soundGrenadeDeflect, 50, false, false);
        
        _grenade.hitEnemies = true;
        _grenade.hspeed = 4;
        _grenade.vspeed = 0;
        instance_create(_grenade.x, y, oFX_Pow);
    }
    else if (o45__pAsimov.x > x && _grenade.hspeed > 0)
    {
        with (o45__Game)
            scrSfx(soundGrenadeDeflect, 50, false, false);
        
        _grenade.hitEnemies = true;
        _grenade.hspeed = -4;
        _grenade.vspeed = 0;
        instance_create(_grenade.x, y, oFX_Pow);
    }
}

var _mine = instance_place(x, y, o45_as_eMine);

if (verify(_mine))
{
    with (o45__Game)
        scrSfx(soundGrenadeDeflect, 50, false, false);
    
    _grenade = instance_create(_mine.x, _mine.y, o45_eGrenade);
    _grenade.sprite_index = s45_as_eMine;
    _grenade.image_index = 1;
    _grenade.image_speed = 0;
    _grenade.hitEnemies = true;
    instance_create(_grenade.x, y, oFX_Pow);
    _mine.hitEnemies = true;
    instance_destroy(_mine);
    
    if (o45__pAsimov.x < x)
    {
        _grenade.hspeed = 2;
        _grenade.vspeed = -1;
    }
    else if (o45__pAsimov.x > x)
    {
        _grenade.hspeed = -2;
        _grenade.vspeed = -1;
    }
}

var _door = instance_place(x, y, o45_as_BaseDoor);

with (_door)
{
    if (hitCount == 0 && openCount == 0)
    {
        with (o45__Game)
            scrSfx(soundDoorDamage, 40);
        
        hp--;
        hitCount = 20;
        
        if (hp <= 0)
        {
            with (o45__Game)
                scrSfx(soundDoorUnlock, 70, false, false);
            
            soundDoorUnlock = sfx_unlock04;
            openCount = 1;
        }
        else if (hp <= 3)
        {
            image_index = 2;
        }
        else if (hp <= 6)
        {
            image_index = 1;
        }
    }
}

var _fireball = instance_place(x, y, o45_eFireball);

with (_fireball)
{
    create_flames = false;
    instance_destroy();
}
