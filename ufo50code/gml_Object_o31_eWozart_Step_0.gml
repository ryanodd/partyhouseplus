if (state == 0)
{
    with (o31_eHove1)
        instance_destroy();
    
    for (var i = 0; i < 2; i++)
    {
        split[i] = instance_create(x, y, o31_eWozartSplit);
        split[i].num = i;
        split[i].sine = 90 + (i * 180);
        split[i].t = 30 * i;
        split[i].dad = id;
    }
    
    split[0].otherHalf = split[1];
    split[1].otherHalf = split[0];
    t = 210;
    state = 10;
}

if (state < 100)
{
    if (life <= 0)
    {
        muteBGM();
        
        with (o31_Mas)
            scrSfx(soundBossDie, 70);
        
        for (var i = 0; i < 2; i++)
        {
            with (split[i])
            {
                var die = instance_create(x, y, o31_BossDie);
                die.dad = other.object_index;
                die.sprite_index = s31_eWozartDeath;
                die.image_index = i;
                die.depth = depth;
                
                if (i == 0)
                    die.type = 1;
                else
                    die.type = 9;
                
                instance_destroy();
            }
        }
        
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
        
        instance_destroy();
    }
}
