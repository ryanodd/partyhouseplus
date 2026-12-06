if (!verify(o08_Mas))
    exit;

var _enemy = id;

if (invincible)
{
    with (o08_Mas)
        scrSfx(soundEnemyInvincible, 50);
    
    exit;
}

var _damage = 1;

with (o08_Mas)
{
    if (debugPowerShot)
        _damage = 6;
}

life -= _damage;

if (life > 0)
{
    with (o08_Mas)
        scrSfx(soundEnemyDamage, 40);
    
    dFlash = 3;
    exit;
}

if (countsAsKill)
{
    with (o08_Mas)
        hitCount++;
}

if (object_index == o08_balloon)
{
    with (o08_Mas)
    {
        scrSfx(soundBalloonScore, 50);
        bPoints = min(bPoints + _enemy.pointsWorth, BONUS_SCORE_MAX);
    }
    
    var bpoints = instance_create(x, y, o08_bpoints);
    
    with (bpoints)
    {
        if (_enemy.pointsWorth == 3)
            image_index = 1;
        
        z = _enemy.z;
        scr08_perspective();
    }
    
    var fx = instance_create(x, y, o08_Explosion);
    
    with (fx)
    {
        sprite_index = s08_FxPow;
        image_speed = 0.5;
        z = _enemy.z;
        scr08_perspective();
    }
    
    instance_destroy();
    exit;
}

if (object_index == o08_enemy19)
{
    with (o08_Mas)
        scrSfx(soundEnemy19Die, 55);
    
    var fx = instance_create(x, y, o08_Explosion);
    
    with (fx)
    {
        flicker = true;
        sprite_index = s08_enemy19dead;
        image_speed = 0.025;
        speed = 1;
        direction = 270;
        z = _enemy.z;
        scr08_perspective();
    }
    
    instance_destroy();
    exit;
}

var expNum, expSpd;

if (explosionType == 0)
{
    expNum = 1;
    expSpd = 0;
}
else if (explosionType == 1)
{
    expNum = 3;
    expSpd = 4;
}

var chanc, shgrav, shspeed;

if (z > 24)
{
    if (!guts)
    {
        with (o08_Mas)
            scrSfx(soundEnemyDie[scrIRandom(2)], 40);
    }
    else
    {
        with (o08_Mas)
            scrSfx(soundEnemyDieGuts[scrIRandom(4)], 40);
    }
    
    chanc = scrChoose(1, 1, 2, 2, 3);
    shspeed = scrChoose(1, 2, 3) * 0.25;
    shgrav = 0.05;
    
    for (var i = 0; i < expNum; i++)
    {
        var fx = instance_create(x, y, o08_Explosion);
        
        with (fx)
        {
            sprite_index = sFX_ExplosionSmall;
            
            if (_enemy.guts)
                sprite_index = s08_Gutsplosion;
            
            image_speed = 1/3;
            speed = expSpd;
            direction = scrIRandom(35) * 10;
            z = _enemy.z;
            scr08_perspective();
        }
    }
}
else
{
    if (!guts)
    {
        with (o08_Mas)
            scrSfx(soundEnemyDie[scrIRandom(2)], 50);
    }
    else
    {
        with (o08_Mas)
            scrSfx(soundEnemyDieGuts[scrIRandom(4)], 50);
    }
    
    chanc = scrIRandomRange(2, 5);
    shspeed = scrChoose(1.5, 2, 2.5, 3);
    shgrav = 0.1;
    
    for (var i = 0; i < expNum; i++)
    {
        var fx = instance_create(x, y, o08_Explosion);
        
        with (fx)
        {
            sprite_index = sFX_ExplosionBig;
            
            if (_enemy.guts)
                sprite_index = s08_Gutsplosion;
            
            image_speed = 1/3;
            speed = expSpd;
            direction = scrIRandom(35) * 10;
            z = _enemy.z;
            scr08_perspective();
        }
    }
}

for (var i = 0; i < chanc; i++)
{
    var sdir = scrIRandomRange(30, 150);
    var _x = xP + lengthdir_x(120 * shgrav, sdir);
    var _y = yP + lengthdir_y(120 * shgrav, sdir);
    var shrap = instance_create(_x, _y, o08_Shrapnel);
    
    with (shrap)
    {
        ygrav = shgrav;
        speed = shspeed;
        direction = sdir;
        depth = _enemy.depth;
        
        if (_enemy.z > 0)
            image_index = _enemy.shrapnel;
    }
}

if (bossType)
{
    muteBGM();
    
    with (o08_Mas)
        scrSfx(soundBossDie, 80);
    
    var _boom = instance_create(x, y, o08_bossDeath);
    
    with (_boom)
    {
        z = other.z;
        sprite_index = other.sprite_index;
        scr08_perspective();
    }
    
    with (o08_eShot01)
        instance_destroy();
    
    with (o08_fBul01)
        instance_destroy();
    
    with (o08_fBul02)
        instance_destroy();
    
    with (o08_Warn2)
        instance_destroy();
    
    with (o08_boss01b)
        instance_destroy();
    
    with (o08_boss02b)
        instance_destroy();
    
    with (o08_boss03b)
        instance_destroy();
    
    with (o08_boss04b)
        instance_destroy();
}

instance_destroy();
