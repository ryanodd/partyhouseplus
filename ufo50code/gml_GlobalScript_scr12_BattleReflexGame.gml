function scr12_BattleReflexGame()
{
    if (!instance_exists(o12_skillAim))
        exit;
    
    var _x = o12_skillAim.x;
    var _y = o12_skillAim.y + 8;
    var _xEnd = viewx + 64 + 256 + 32;
    var _player = party[currPlayer];
    
    if (_player.perkDOG == 0 && !battleParty[currPlayer].berserk)
    {
        if (o12_skillAim.hspeed > 0)
        {
            if (holdRight)
                o12_skillAim.hspeed = 3;
            else
                o12_skillAim.hspeed = 2;
        }
    }
    
    if (_player.perkDOG == 1 || battleParty[currPlayer].berserk)
    {
        if (battleParty[currPlayer].state == 11)
        {
            if (position_meeting(_x, _y, o12_skillHit))
            {
                with (o12_skillAim)
                {
                    x += rand(0, 22);
                    _x = x;
                }
                
                if (position_meeting(_x, _y, o12_skillCrit))
                {
                    scrSfx(soundReflexCrit, 50);
                    shots[currShot] = 2;
                    var obj = instance_create(_x, _y, o12_skillMark);
                    obj.val = 2;
                }
                else if (position_meeting(_x, _y, o12_skillHit))
                {
                    scrSfx(soundReflexHit, 50);
                    shots[currShot] = 1;
                    var obj = instance_create(_x, _y, o12_skillMark);
                    obj.val = 1;
                }
                else
                {
                    scrSfx(soundReflexMiss, 50);
                    shots[currShot] = 0;
                    var obj = instance_create(_x, _y, o12_skillMark);
                    obj.val = 0;
                }
                
                currShot += 1;
            }
        }
    }
    else if (scr12_ItemCheckType(_player.rightHand) == "HEAVY")
    {
        if (fire2 && o12_skillAim.timer > 30)
        {
            if (shotTimer > 0)
            {
                shotTimer -= 1;
            }
            else
            {
                if (position_meeting(_x, _y, o12_skillHit))
                {
                    scrSfx(soundReflexHit, 50);
                    shots[currShot] = 1;
                    var obj = instance_create(_x, _y, o12_skillMark);
                    obj.val = 1;
                }
                else
                {
                    scrSfx(soundReflexMiss, 50);
                    shots[currShot] = 0;
                    var obj = instance_create(_x, _y, o12_skillMark);
                    obj.val = 0;
                }
                
                shotTimer = 4;
                currShot += 1;
            }
        }
        
        if (_x > _xEnd)
        {
            scrSfx(soundReflexMiss, 50);
            
            for (var i = currShot; i < maxShots; i++)
                shots[i] = 0;
            
            currShot = maxShots;
        }
    }
    else if (fire2pressed)
    {
        if (instance_exists(o12_skillAim))
        {
            if (o12_skillAim.timer > 30)
            {
                if (position_meeting(_x, _y, o12_skillCrit))
                {
                    scrSfx(soundReflexCrit, 50);
                    shots[currShot] = 2;
                    var obj = instance_create(_x, _y, o12_skillMark);
                    obj.val = 2;
                }
                else if (position_meeting(_x, _y, o12_skillHit))
                {
                    scrSfx(soundReflexHit, 50);
                    shots[currShot] = 1;
                    var obj = instance_create(_x, _y, o12_skillMark);
                    obj.val = 1;
                }
                else
                {
                    scrSfx(soundReflexMiss, 50);
                    shots[currShot] = 0;
                    var obj = instance_create(_x, _y, o12_skillMark);
                    obj.val = 0;
                }
                
                currShot += 1;
            }
        }
    }
    else if (_x > _xEnd)
    {
        scrSfx(soundReflexMiss, 50);
        
        for (var i = currShot; i < maxShots; i++)
            shots[i] = 0;
        
        currShot = maxShots;
    }
    
    if (currShot >= maxShots)
    {
        with (o12_skillCheck)
            instance_destroy();
        
        with (o12_skillAim)
            instance_destroy();
        
        miscCount = 30;
        substate = GAMESTATE_BATTLE_VERIFY_TARGET_ENEMY;
    }
}
