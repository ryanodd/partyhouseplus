hit = false;
var enemy = instance_place(x, y, oEnemy);

if (verify(enemy))
{
    if (enemy.invincible != 1)
    {
        hit = true;
        var softEnemy = enemy.soft;
        
        if (shotType == 0)
        {
            var spark = instance_create(x, y, o46_FxSpark);
            spark.direction = 180 + scrIRandomRange(-30, 30);
            spark.speed = 3;
        }
        
        if (enemy.invincible == 0)
        {
            with (enemy)
                scr46_eDamage(other.damage, other.num);
        }
        else if (verify(o46_Mas))
        {
            scrSfx(o46_Mas.soundEnemyShield, 22);
        }
        
        if (!(passThru && softEnemy))
        {
            instance_destroy();
            exit;
        }
    }
}

var balloon = instance_place(x, y, o46_Balloon);

if (verify(balloon))
{
    if (balloon.invincible != 1)
    {
        if (verify(o46_Mas))
            scrSfx(o46_Mas.soundBalloonPop, 47);
        
        hit = true;
        
        if (shotType == 0)
        {
            var spark = instance_create(x, y, o46_FxSpark);
            spark.direction = 180 + scrIRandomRange(-30, 30);
            spark.speed = 3;
        }
        
        with (balloon)
        {
            var fx = instance_create(x, y, o46_Score);
            
            if (global.g46_photochain < 6)
            {
                scr46_score(10, other.num);
                fx.image_index = 0;
            }
            else if (global.g46_photochain < 12)
            {
                scr46_score(50, other.num);
                fx.image_index = 1;
            }
            else if (global.g46_photochain < 18)
            {
                scr46_score(100, other.num);
                fx.image_index = 2;
            }
            else
            {
                scr46_score(200, other.num);
                fx.image_index = 3;
            }
            
            scrFX(s46_Puff, 1/3, x, y);
            var stardir = scrChoose(0, 30, 60);
            
            for (var i = 0; i < 3; i++)
            {
                var spark = instance_create(x, y, o46_FxSpark);
                spark.direction = stardir + (i * 120) + scrChoose(-20, -10, 0, 10, 20);
                spark.speed = scrChoose(3, 4, 5);
            }
            
            instance_destroy();
        }
        
        global.g46_photochain++;
        
        if (!passThru)
            instance_destroy();
        
        exit;
    }
}

var dest = instance_place(x, y, o46__Destructible);

if (verify(dest))
{
    hit = true;
    
    if (shotType == 0)
    {
        var spark = instance_create(x, y, o46_FxSpark);
        spark.direction = 180 + scrIRandomRange(-30, 30);
        spark.speed = 3;
    }
    
    with (dest)
    {
        num = other.num;
        
        if (life > 1)
        {
            scr46_score(1, num);
            dFlash = 1;
            life--;
        }
        else
        {
            instance_destroy();
        }
    }
    
    if (verify(dest) || !passThru)
        instance_destroy();
    
    exit;
}
