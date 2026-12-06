function scr01_EnemyDie()
{
    var pLeft = false;
    
    if (instance_exists(o01__Player))
    {
        if (o01__Player.x < x)
            pLeft = true;
    }
    
    if (scrOnScreenEx(0))
    {
        if (deathType == -1)
        {
            if (hp > -100)
                scrSfx(sfx_burn01, 60);
            
            instance_create(x, y, o01_fxFire);
        }
        else if (deathType == 0)
        {
            if (hp > -100)
                scrSfx(sfx_burn01, 60);
            
            var die = instance_create(x, y, o01_EnemyDie);
            
            if (!pLeft)
            {
                die.faceLeft = true;
                die.hspeed = -1;
            }
        }
        else if (deathType == 1)
        {
            if (hp > -100)
                scrSfx(sfx_burn02, 61);
            
            instance_create(x, y, o01_fxFireGen);
            var die = instance_create(x, y, o01_EnemyDie);
            die.sprite_index = s01_EnemyDieMed;
            
            if (!pLeft)
            {
                die.faceLeft = true;
                die.hspeed = -1;
            }
        }
        else if (deathType == 2)
        {
            if (hp > -100)
                scrSfx(sfx_burn02, 61);
            
            instance_create(x, y - 16, o01_fxFireGen);
            instance_create(x, y + 16, o01_fxFireGen);
            var die = instance_create(x, y - 16, o01_EnemyDie);
            die.sprite_index = s01_EnemyDieMed;
            
            if (!pLeft)
            {
                die.faceLeft = true;
                die.hspeed = -1;
            }
            
            die = instance_create(x, y + 16, o01_EnemyDie);
            die.sprite_index = s01_EnemyDieMed;
            
            if (!pLeft)
            {
                die.faceLeft = true;
                die.hspeed = -1;
            }
        }
        else if (deathType == 3)
        {
            if (hp > -100)
                scrSfx(sfx_burn01, 60);
            
            var die = instance_create(x - 8, y, o01_EnemyDie);
            
            if (!pLeft)
            {
                die.faceLeft = true;
                die.hspeed = -1;
            }
            
            die = instance_create(x + 8, y, o01_EnemyDie);
            
            if (!pLeft)
            {
                die.faceLeft = true;
                die.hspeed = -1;
            }
        }
    }
    
    instance_destroy();
}
