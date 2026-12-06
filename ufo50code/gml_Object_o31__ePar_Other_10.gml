if (bossType)
{
    with (o31__ePar)
    {
        if (passivelyDeletable)
            instance_destroy();
    }
    
    with (o31__eBulletPar)
    {
        if (passivelyDeletable)
            instance_destroy();
    }
}

if (deathAnim == 1)
{
    with (o31_Mas)
        scrSfx(soundEnemyDieDefault, 50, false, false);
    
    var fx = scrFX(s31_FxExplosion1, 1/3, x + xCenter, y + yCenter);
    fx.depth = -10;
    var fxdir = scrIRandom(23) * 15;
    
    for (var i = 0; i < 3; i++)
    {
        fxdir = scrWrap(fxdir + 120, 360);
        var _x = x + xCenter + lengthdir_x(12, fxdir);
        var _y = y + yCenter + lengthdir_y(12, fxdir);
        fx = instance_create(_x, _y, o31_FxStar);
        fx.t = i;
        fx.direction = fxdir;
        fx.speed = 4;
        fx.depth = -11;
    }
}
else if (deathAnim == 2)
{
    with (o31_Mas)
        scrSfx(soundEnemyDieSmoke[scrIRandom(2)], 50, false, false);
    
    var fx = scrFX(s31_FxSmoke, 0.25, x + xCenter, y + yCenter);
    fx.depth = -10;
}

switch (object_index)
{
    case o31_eGoon:
    case o31_eGrunt:
        with (o31_Mas)
            scrSfx(soundGoonDie, 50, false, false);
        
        var fx = instance_create(x, y, o31_EnemyDie);
        fx.dad = object_index;
        fx.rngSeed = rngSeed;
        fx.dropRate = 60;
        fx.xCenter = 0;
        fx.yCenter = 24;
        fx.ys = y;
        fx.xsp = 1;
        fx.ysp = -2;
        fx.sprite_index = s31_eGoonDeath;
        fx.depth = depth;
        
        if (dir < 90 || dir >= 270)
            fx.face = -1;
        else
            fx.face = 1;
        
        break;
    
    case o31_eFirel:
        if (core)
        {
            var _direction = 15 + (scrIRandom(5) * 30);
            
            for (var i = 0; i < 2; i++)
            {
                _direction = scrWrap(_direction + (180 * i), 360);
                var _x = round(x + lengthdir_x(6, _direction));
                var _y = round(y + lengthdir_y(6, _direction));
                var _miniFlame = instance_create(_x, _y, o31_eFirel);
                
                with (_miniFlame)
                {
                    sprite_index = s31_eFirelSmall;
                    core = false;
                    deathAnim = 0;
                    invincible = 2;
                    sine = _direction + 90;
                    direction = _direction;
                    speed = 2/3;
                }
            }
        }
        
        break;
    
    case o31_eSniper:
        with (o31_Mas)
            scrSfx(soundSniperDie, 60, false, false);
        
        var fx = instance_create(x, y, o31_EnemyDie);
        fx.dad = object_index;
        fx.sprite_index = s31_eSniper;
        fx.depth = depth;
        break;
    
    case o31_eTank:
        with (o31_Mas)
            scrSfx(soundBossDie, 70);
        
        with (pit[0])
            instance_destroy();
        
        with (pit[1])
            instance_destroy();
        
        var fx = instance_create(x, y, o31_BossDie);
        
        with (fx)
        {
            dad = other.object_index;
            type = TYPE_MINIBOSS;
            xCenter = 32;
            yCenter = 32;
            xCard = 1280;
            yCard = 1344;
            sprite_index = s31_eTankDead;
            depth = other.depth;
        }
        
        break;
    
    case o31_eSlorp:
        muteBGM();
        
        with (o31_Mas)
            scrSfx(soundBossDie, 70);
        
        with (hand[0])
            instance_destroy();
        
        with (hand[1])
            instance_destroy();
        
        var fx = instance_create(x, y, o31_BossDie);
        
        with (fx)
        {
            dad = other.object_index;
            type = TYPE_STAGE_BOSS;
            sprite_index = s31_eSlorpDead;
            depth = other.depth;
        }
        
        break;
    
    case o31_eWarg:
    case o31_eWargB:
        with (o31_Mas)
            scrSfx(soundWargDie, 50, false, false);
        
        var fx = instance_create(x, y, o31_EnemyDie);
        fx.dad = object_index;
        fx.rngSeed = rngSeed;
        fx.face = face;
        fx.sprite_index = s31_eWargDeath;
        fx.depth = depth;
        
        if (sprite_index == s31_eWargFront)
            fx.image_index = 0;
        else if (sprite_index == s31_eWargBack)
            fx.image_index = 1;
        else
            fx.image_index = 2;
        
        break;
    
    case o31_eToytrain:
        if (num < 5)
        {
            with (carNext)
            {
                passive = false;
                
                if ((num % 2) == 0)
                    image_index -= 3;
                else
                    image_index -= 6;
                
                invincible = 0;
            }
        }
        
        break;
    
    case o31_eBombo:
        var fx = scrFX(s31_Flare, 1/3, x, y);
        fx.depth = depth + 1;
        break;
    
    case o31_eGnome:
    case o31_eGnomeH:
    case o31_eGnomeG:
        with (o31_Mas)
            scrSfx(soundGnomeDie, 50, false, false);
        
        var fx = instance_create(x, y, o31_EnemyDie);
        fx.dad = object_index;
        fx.rngSeed = rngSeed;
        fx.dropRate = 30;
        fx.ysp = -2;
        fx.sprite_index = s31_eGnomeDeath;
        fx.depth = depth;
        
        if (dir < 90 || dir >= 270)
            fx.face = 1;
        else
            fx.face = -1;
        
        break;
    
    case o31_eDashi:
        with (o31_Mas)
            scrSfx(soundDashiDie, 50, false, false);
        
        var fx = instance_create(x, y, o31_EnemyDie);
        fx.dad = object_index;
        fx.rngSeed = rngSeed;
        fx.dropRate = 60;
        fx.sprite_index = sprite_index;
        fx.image_index = 7;
        fx.depth = depth;
        break;
    
    case o31_ePlo:
        with (o31_Mas)
            scrSfx(soundBossDie, 70);
        
        with (o31_eRocket)
            instance_destroy();
        
        with (damager)
            instance_destroy();
        
        var fx = instance_create(x, y, o31_BossDie);
        
        with (fx)
        {
            dad = other.object_index;
            type = TYPE_MINIBOSS;
            xCenter = 64;
            yCenter = 32;
            xCard = 2048;
            yCard = 1408;
            wall = other.wall;
            sprite_index = s31_ePloDeath;
            depth = other.depth;
        }
        
        break;
    
    case o31_eWozartSplit:
        break;
    
    case o31_eCrabber:
        with (o31_Mas)
            scrSfx(soundCrabberDie, 50, false, false);
        
        var fx = instance_create(x, y, o31_EnemyDie);
        fx.dad = object_index;
        fx.rngSeed = rngSeed;
        fx.dropRate = 60;
        fx.yOff = -8;
        fx.sprite_index = s31_eCrabberDeath;
        fx.depth = depth;
        break;
    
    case o31_eNecrom:
        muteBGM();
        
        with (o31_Mas)
            scrSfx(soundBossDie, 70);
        
        with (o31_eBullet9)
            instance_destroy();
        
        with (o31_eTorch)
        {
            state = 0;
            t = 0;
        }
        
        var fx = instance_create(x, y, o31_BossDie);
        
        with (fx)
        {
            dad = other.object_index;
            type = TYPE_MINIBOSS;
            xCard = 896;
            yCard = 2288;
            sprite_index = s31_eNecromDeath;
            depth = other.depth;
        }
        
        break;
    
    case o31_eSeeker:
        with (o31_Mas)
            scrSfx(soundSeekerDie, 50, false, false);
        
        with (block)
            instance_destroy();
        
        var fx = instance_create(x, y, o31_EnemyDie);
        fx.dad = object_index;
        fx.rngSeed = rngSeed;
        fx.dropRate = 100;
        fx.sprite_index = s31_eSeekerDeath;
        fx.depth = depth;
        break;
    
    case o31_eWorm:
        if (!miniworm)
        {
            with (o31_Mas)
                scrSfx(soundWormSplit, 50, false, false);
            
            var fx = scrFX(s31_FxExplosion2, 0.25, x, y);
            fx.depth = depth;
        }
        
        for (var i = 0; i < siz; i++)
        {
            if (instance_exists(tail[i]))
            {
                if (!miniworm && !tail[i].burrow)
                {
                    var fx = instance_create(tail[i].x, tail[i].y, o31_EnemyDie);
                    fx.dad = object_index;
                    fx.rngSeed = rngSeed;
                    fx.num = i;
                    fx.dir = dir;
                    fx.t = (i + 1) * 5;
                    fx.sprite_index = s31_eWorm;
                    fx.image_index = 10;
                    fx.depth = tail[i].depth;
                }
                
                with (tail[i])
                    instance_destroy();
            }
        }
        
        break;
    
    case o31_eGryb:
        with (o31_Mas)
            scrSfx(soundBossDie, 70);
        
        with (o31_eGrybBody)
        {
            var _x = x + scrIRandomRange(-8, 8);
            var _y = y + scrIRandomRange(-8, 8);
            fx = scrFX(s31_FxExplosion1, 1/3, _x, _y);
            fx.depth = depth;
            var fxdir = scrIRandom(23) * 15;
            _x = x + lengthdir_x(12, fxdir);
            _y = y + lengthdir_y(12, fxdir);
            fx = instance_create(_x, _y, o31_FxStar);
            fx.direction = fxdir;
            fx.speed = 4;
            fx.depth = -1;
            instance_destroy();
        }
        
        var fx = instance_create(x, y, o31_BossDie);
        
        with (fx)
        {
            dad = other.object_index;
            type = TYPE_MINIBOSS;
            xCard = 128;
            yCard = 528;
            sprite_index = s31_eGrybDeath;
            depth = other.depth;
        }
        
        break;
    
    case o31_eSlimer:
        with (o31_Mas)
            scrSfx(soundSlimerDie, 50, false, false);
        
        var fx = instance_create(x, y, o31_EnemyDie);
        fx.dad = object_index;
        fx.rngSeed = rngSeed;
        fx.dropRate = 30;
        fx.dir = dir;
        fx.sprite_index = s31_eSlimer;
        fx.image_index = 3;
        fx.depth = depth + 1;
        break;
    
    case o31_eElfazarHum:
        muteBGM();
        
        with (o31_Mas)
            scrSfx(soundBossDie, 70);
        
        with (o31_FxCharge)
            instance_destroy();
        
        var fx = instance_create(x, 80, o31_BossDie);
        
        with (fx)
        {
            dad = other.object_index;
            type = TYPE_ELFAZAR;
            sprite_index = s31_eElfazarHumDeath;
            depth = other.depth;
        }
        
        break;
    
    case o31_eZalCore:
        with (o31_Mas)
            scrSfx(soundZalcoreDie, 50, false, false);
        
        var fx = scrFX(s31_FxBlockoff, 0.5, x, y);
        fx.depth = depth;
        
        with (o31_eZalCore)
            spd += 0.35;
        
        with (o31_eZalCoreMas)
            event_user(0);
        
        break;
    
    case o31_eZalCoreEnd:
        muteBGM();
        
        with (o31_Mas)
            scrSfx(soundBossDie, 70);
        
        var fx = instance_create(x, y, o31_BossDie);
        
        with (fx)
        {
            dad = other.object_index;
            type = TYPE_STAGE_BOSS;
            sprite_index = s31_eZalCoreDeath;
            depth = other.depth;
        }
        
        break;
}

instance_destroy();
