var _enemy = instance_place(x, y, o07__Enemy);

if (_enemy)
{
    var _object_index = _enemy.object_index;
    var _dir = direction;
    var _cancel = false;
    var _v = false;
    
    with (o07_pDrone)
        _v = isHacking == _enemy;
    
    if (_object_index == o07_eWallCrawlBig || _object_index == o07_eBossBig || _object_index == o07_eBossHang || _object_index == o07_eBossWiz || _object_index == o07_eBossX_Phase3_Head)
        damage = round(damage * 0.5);
    
    if (_object_index == o07_eBossWiz && _enemy.state == 5)
        _cancel = true;
    
    if (!_cancel)
    {
        if (_enemy.invincibility == 0 || ignoreInvincible || _v)
        {
            var doDamage = true;
            
            if (_enemy.type == 1 && abs(hspeed) > abs(vspeed))
            {
                doDamage = false;
            }
            else if (_enemy.type == 2)
            {
                doDamage = false;
                
                if ((_enemy.weakSpot == 1 && vspeed > 0 && x > (_enemy.x - 32) && x < (_enemy.x + 32)) || (_enemy.weakSpot == 2 && abs(hspeed) > abs(vspeed) && y > (_enemy.y - 32) && y < (_enemy.y + 32)) || (_enemy.weakSpot == 3 && vspeed < 0 && x > (_enemy.x - 32) && x < (_enemy.x + 32)))
                    doDamage = true;
            }
            else if ((_enemy.weakSpot == 1 && vspeed <= 0) || (_enemy.weakSpot == 2 && abs(hspeed) > abs(vspeed)) || (_enemy.weakSpot == 3 && vspeed >= 0) || _enemy.weakSpot == 4 || (_enemy.weakSpot == 5 && abs(vspeed) > abs(hspeed)))
            {
                doDamage = false;
            }
            
            if (_object_index == o07_eRailbot)
                doDamage = false;
            
            if (doDamage)
            {
                if (_v)
                    damage += 5;
                
                _enemy.hp = floor((_enemy.hp - damage) / 5) * 5;
                
                with (_enemy)
                {
                    if (o07_Player.leechFrom == id && o07_Player.leechNum == -1)
                        o07_Player.leechNum = ceil(point_distance(o07_Player.x, o07_Player.y, x, y) / 8);
                    
                    invincibility = 10;
                    blink = 10;
                    alarm[11] = 1;
                }
            }
            else if (_enemy.reflectShot)
            {
                with (o07__Game)
                    scrSfx(soundEnemyHitReflect, 32, false, false);
                
                if (_object_index == o07_eEyeTurretBig)
                    _enemy.image_index = 1;
                
                if (_object_index == o07_eBossX_Phase3_Head)
                    _enemy.image_index = 0;
                
                if (_object_index == o07_eShieldMoth2)
                    _enemy.image_index = 0;
                
                if (_object_index == o07_eGravEater || _object_index == o07_eGravEater2)
                    _enemy.image_index = 4;
                
                var _shot = scrCreateBullet(o07__EnemyShot, x, y, (_dir + 180 + scrIRandomRange(-45, 45)) % 360, 0, 0, 4);
                _shot.sprite_index = s07_eShotWild;
                _shot.image_index = scrIRandom(4);
                _shot.image_angle = scrIRandom(3) * 90;
            }
        }
        
        instance_create(x, y, oFX_WhiteBall);
        instance_destroy();
        exit;
    }
}

_enemy = instance_place(x, y, o07__EnemyMoveable);

if (_enemy)
{
    var _object_index = _enemy.object_index;
    var _dir = direction;
    var _v = false;
    
    with (o07_pDrone)
        _v = isHacking == _enemy;
    
    if (_object_index == o07_eBossFlip || _object_index == o07_eBossX_Phase1 || _object_index == o07_eBossX_Phase2 || _object_index == o07_eBossX_Phase3)
        damage = round(damage * 0.5);
    
    if (_enemy.invincibility == 0 || ignoreInvincible || _v)
    {
        var doDamage = true;
        
        if (_enemy.weakSpot == 4 && ((y > (_enemy.y - 12) && _enemy.image_yscale == -1) || (y < (_enemy.y + 12) && _enemy.image_yscale == 1)))
            doDamage = false;
        else if (_enemy.weakSpot == 2 && (sign(hspeed) != sign(_enemy.image_xscale) || (_enemy.image_xscale == 1 && x > (_enemy.x - _enemy.sprite_xoffset)) || (_enemy.image_xscale == -1 && x < ((_enemy.x - _enemy.sprite_xoffset) + _enemy.sprite_width))))
            doDamage = false;
        else if (_enemy.weakSpot == 3)
            doDamage = false;
        
        if (doDamage)
        {
            if (_v)
                damage += 5;
            
            _enemy.hp = floor((_enemy.hp - damage) / 5) * 5;
            
            with (_enemy)
            {
                if (o07_Player.leechFrom == id && o07_Player.leechNum == -1)
                    o07_Player.leechNum = ceil(point_distance(o07_Player.x, o07_Player.y, x, y) / 8);
                
                invincibility = 10;
                blink = 10;
                alarm[11] = 1;
            }
        }
        else if (_enemy.reflectShot)
        {
            with (o07__Game)
                scrSfx(soundEnemyHitReflect, 32, false, false);
            
            var _shot = scrCreateBullet(o07__EnemyShot, x, y, _dir + 180 + scrIRandomRange(-20, 20), 0, 0, 4);
            _shot.sprite_index = s07_eShotWild;
            _shot.image_index = scrIRandom(4);
            _shot.image_angle = scrIRandom(3) * 90;
            
            if (_object_index == o07_eBossX_Phase1)
                _enemy.armorFlash = 5;
        }
    }
    
    instance_create(x, y, oFX_WhiteBall);
    instance_destroy();
    exit;
}

var _wall_explode = instance_place(x, y, o07_WallExplode);

if (_wall_explode)
{
    if (sprite_index != s07_pShotPower && sprite_index != s07_pFireWave)
    {
        if (!phase)
        {
            instance_create(x, y, oFX_WhiteBall);
            instance_destroy();
            exit;
        }
    }
    else
    {
        with (_wall_explode)
        {
            if (exploding == -1)
                exploding = explodingMax;
        }
        
        if (!phase)
        {
            instance_destroy();
            exit;
        }
    }
}

if (cancelBullets)
{
    var _enemy_shot = instance_place(x, y, o07__EnemyShot);
    
    if (_enemy_shot)
    {
        with (_enemy_shot)
        {
            instance_create(x, y, oFX_WhiteBall);
            instance_destroy();
        }
        
        with (instance_create(x, y, oFX_ExplosionSmall))
            vspeed = -2;
        
        with (instance_create(x, y, oFX_ExplosionSmall))
            vspeed = 2;
        
        instance_destroy();
        exit;
    }
}

if (!phase)
{
    var _wall = instance_place(x, y, obj_floor);
    
    if (_wall)
    {
        instance_create(x, y, oFX_WhiteBall);
        
        if (sprite_index == s07_pShotPower)
        {
            repeat (max(3 - instance_number(o07_pShot) - (instance_number(oFX_ExplosionSmall) / 3), 1))
            {
                with (instance_create(x, y, oFX_ExplosionSmall))
                {
                    direction = scrIRandom(360);
                    speed = 1;
                }
            }
        }
        
        instance_destroy();
        exit;
    }
}
