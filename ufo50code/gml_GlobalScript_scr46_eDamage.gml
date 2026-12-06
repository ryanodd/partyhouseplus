function scr46_eDamage(arg0, arg1)
{
    var damageDeal = arg0;
    var playerRef = arg1;
    
    if (photoed)
    {
        damageDeal++;
        tPhotoDamage = 2;
    }
    
    life -= damageDeal;
    
    if (life > 0)
    {
        if (!muted && photoed && verify(o46_Mas))
            scrSfx(o46_Mas.soundEnemyDamage, 30);
        
        muted = false;
        
        if (worth > 0)
            scr46_score(1, playerRef);
        
        dFlash = 1;
    }
    else
    {
        if (lifer)
        {
            if (verify(o46_Mas))
                scrSfx(o46_Mas.soundLiferDie, 45);
            
            var ldead = instance_create(x, y, o46_eLiferDeath);
            ldead.sprite_index = sprite_index;
            ldead.image_index = image_index;
            ldead.depth = depth;
            instance_destroy();
            exit;
        }
        
        if (instance_exists(o46_Mas) && !soft)
        {
            o46_Mas.juiceChain++;
            
            if (o46_Mas.juiceChain >= 6)
            {
                o46_Mas.juiceChain -= 6;
                instance_create(x, y, o46_PhotoJuice);
            }
        }
        
        with (o46_FxSpark)
        {
            if (!photo)
                instance_destroy();
        }
        
        if (!photoed)
        {
            if (revenger)
            {
                var pp = scr46_ClosestPlayer(x, y);
                
                if (verify(pp))
                {
                    if (verify(o46_Mas))
                        scrSfx(o46_Mas.soundEnemyDieRevenge, 35);
                    
                    var bDir = point_direction(x, y, pp.x, pp.y);
                    bDir = round(bDir / 10) * 10;
                    var rbullet = instance_create(x, y, o46_eBulletWarn);
                    rbullet.dir = bDir;
                    rbullet.spd = 1;
                }
            }
            else
            {
                if (!muted && verify(o46_Mas))
                {
                    if (popcorn)
                        scrSfx(o46_Mas.soundEnemyDiePopcorn, 30, false, false);
                    else if (explosionType == 0)
                        scrSfx(o46_Mas.soundEnemyDieNormal, 40);
                    else
                        scrSfx(o46_Mas.soundEnemyDieBig, 50);
                }
                
                scr46_FxPuff(x, y, explosionType);
            }
        }
        else
        {
            if (!muted && verify(o46_Mas))
                scrSfx(o46_Mas.soundEnemyDiePhoto, 50);
            
            scrFX(s46_ExplosionPhoto, 0.5, x, y);
            var shock = instance_create(x, y, o46_PhotoShockwave);
            shock.num = playerRef;
            var stardir = scrChoose(0, 30, 60);
            
            for (var i = 0; i < 6; i++)
            {
                var spark = instance_create(x, y, o46_FxSpark);
                spark.direction = stardir + (i * 60) + scrChoose(-10, -5, 0, 5, 10);
                spark.speed = scrChoose(5, 6, 7);
                spark.photo = true;
            }
        }
        
        if (worth > 0)
        {
            var xScore;
            
            if (!photoed)
            {
                xScore = x;
                scr46_score(worth, playerRef);
            }
            else
            {
                xScore = x + 8;
                
                with (instance_create(x - 8, y, o46_Score))
                    image_index = 5;
                
                scr46_score(floor(worth * 2), playerRef);
            }
            
            with (instance_create(xScore, y, o46_Score))
            {
                if (other.worth == 10)
                    image_index = 0;
                
                if (other.worth == 50)
                    image_index = 1;
                
                if (other.worth == 100)
                    image_index = 2;
                
                if (other.worth == 200)
                    image_index = 3;
                
                if (other.worth == 500)
                    image_index = 4;
            }
        }
        
        instance_destroy();
    }
}
