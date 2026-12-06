function scr42_HurtPlayer(arg0, arg1, arg2, arg3)
{
    with (arg0)
    {
        disableMovement = true;
        var xFX = floor((x + arg1) * 0.5);
        var yFX = floor((y + arg2) * 0.5);
        scr42_FX(s42_Pow, 0.5, xFX, yFX);
        
        if (x < arg1)
        {
            scrJPlat_Accelerate(id, -HURT_X, HURT_Y * gravDir, 1, false);
            faceDirection = 1;
        }
        else
        {
            scrJPlat_Accelerate(id, HURT_X, HURT_Y * gravDir, 1, false);
            faceDirection = -1;
        }
        
        var dropMore = wasBlocked;
        scr42_RestoreNormal();
        
        if (o42_Game.objective == o42_Game.OBJECTIVE_KO)
        {
            hp -= arg3;
            
            if (hp < 0)
                hp = 0;
        }
        
        if (o42_Game.objective == o42_Game.OBJECTIVE_RING)
        {
            var dropper;
            
            if (o42_Game.NUM_FIGHTERS == 3 && fightID == 2)
                dropper = o42_Game.fighter[1];
            else
                dropper = id;
            
            var ringXDir = scrChoose(1, -1);
            var ringsDropped = min(o42_Game.ringDrop, dropper.rings);
            
            if (dropMore)
                ringsDropped = min(o42_Game.ringDropDizzy, dropper.rings);
            
            for (var i = ringsDropped; i > 0; i--)
            {
                var ring = instance_create(x, y, o42_Ring);
                
                with (ring)
                {
                    sprite_index = s42_Ring;
                    deltaX = ringXDir * rand(2, 5);
                    ringXDir *= -1;
                    deltaY = rand(-2, -7);
                    gravityOn = true;
                    ignoreFloor = false;
                    ignoreWalls = false;
                    state = STATE_READY;
                    scrJPlat_ObjectExitWall(id, 1);
                }
            }
            
            dropper.rings -= ringsDropped;
            
            if (o42_Game.FORCE_RING_SPAWN && ringsDropped == 0)
                o42_Game.matchTimer = 2;
        }
        
        hurt = true;
        
        if (hp <= 0)
        {
            scrSfx(o42_Game.soundDamage[scrChoose(0, 1, 2)], 60);
            scr42_FreezeFrame(64);
            return true;
        }
        else
        {
            scrSfx(o42_Game.soundDamage[scrChoose(0, 1, 2)], 60);
            
            if (o42_Game.HIT_PAUSE)
                scr42_FreezeFrame(8);
            
            return false;
        }
    }
    
    return false;
}
