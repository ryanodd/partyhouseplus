if (!MINE_REMOTE)
    mineTimer++;

lureTimer++;

if (lureTimer >= LURE_TIMER_MAX)
{
    MINE_LURE = false;
    
    with (o30__Enemy)
        lured = false;
}

if (mineTimer >= (MINE_TIMER_MAX + (MINE_LURE * MINE_LURE_ADD_TIME)))
{
    scrSfx(o30_Game.soundBombExplode, 70);
    scrFFrame(12);
    
    with (o30_Landmine)
    {
        instance_create(x + 8, y + 8, o30_ExplosionRound);
        
        for (var i = 0; i < 360; i += 45)
            instance_create(x + 8 + (32 * dcos(i)), (y + 8) - (32 * dsin(i)), o30_ExplosionRound);
        
        if (MINE_SPRAY)
        {
            var i = 0.5;
            
            while (i <= 8)
            {
                if (i == floor(i) || MINE_SPRAY == 2)
                {
                    var shot = instance_create(x, y, o30_BasicShot);
                    scrJTopDown_Accelerate(shot, i, BULLET_SPEED, 1, false);
                    shot.SHOOT_PUSH = 3.5;
                    shot.damage = 2 * MINE_SPRAY;
                }
                
                i += 0.5;
            }
        }
        
        instance_destroy();
    }
}
