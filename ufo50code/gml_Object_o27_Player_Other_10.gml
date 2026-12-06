scrSfx(sfx_nope03, 50);
saved = 0;
clearTime = 10;

for (var i = 0; i < ds_list_size(followList); i++)
{
    var _follower = ds_list_find_value(followList, i);
    
    if (verify(_follower))
    {
        var _star = instance_position(_follower.x + 8, _follower.y + 8, o27__FloorStar);
        
        if (_follower.state > -1 && verify(_star))
        {
            if (!_star.winFlash)
            {
                scrSfx(sfx_score03, 76);
                saved += 1;
                collected += 1;
                o27__Game.savedTotal += 1;
                var _fx = instance_create(_follower.x, _follower.y, o27_FollowClear);
                _fx.val = clearTime;
                _fx.alarm[1] = clearTime;
                clearTime += 10;
            }
        }
        else
        {
            var _obj = instance_create(_follower.x, _follower.y, o27_FollowClear);
            
            with (_follower)
            {
                if ((x % 16) == 0)
                    lastTileX = x;
                
                if ((y % 16) == 0)
                    lastTileY = y;
            }
            
            _obj.x = _follower.lastTileX;
            _obj.y = _follower.lastTileY;
            _obj.type = 1;
            _obj.alarm[1] = clearTime;
            clearTime += 10;
        }
    }
    
    with (_follower)
        instance_destroy();
}

ds_list_clear(followList);

if (saved > o27__Game.biggestDropoff)
    o27__Game.biggestDropoff = saved;

if (saved >= o27__Game.GARDEN_GOAL)
    scrWin(global.GARDEN_WIN);

if (o27__Game.rank == 0 && o27__Game.savedTotal >= 50)
{
    o27__Game.rank += 1;
}
else if (o27__Game.rank == 1 && o27__Game.savedTotal >= 100)
{
    o27__Game.rank += 1;
}
else if (o27__Game.rank == 2 && o27__Game.savedTotal >= 150)
{
    o27__Game.rank += 1;
}
else if (o27__Game.rank == 3 && o27__Game.savedTotal >= o27__Game.GOLD_GOAL)
{
    scrBGM(bgm27_stingWin, false);
    
    if (o27__Game.myScore >= o27__Game.CHERRY_GOAL)
        scrWin(2);
    else
        scrWin(1);
    
    scrSaveGame(0);
    
    with (o27__Game)
    {
        state = 100;
        substate = 0;
        alarm[1] = -1;
        alarm[3] = 1;
    }
    
    with (o27_Player)
    {
        visible = false;
        z = 0;
        instance_create(x, y, o27_PlayerHappy);
    }
    
    with (o27_bgWitch)
    {
        visible = false;
        instance_create(x, y, o27_WitchMad);
    }
    
    with (o27_FollowClear)
        instance_destroy();
    
    with (o27__Follower)
        instance_destroy();
    
    with (o27_EnemyAppear)
        instance_destroy();
    
    with (o27__Enemy)
        instance_destroy();
    
    with (o27__eMush)
        instance_destroy();
    
    with (o27__FloorStar)
        instance_destroy();
}

o27__Game.savedTotalPrev = o27__Game.savedTotal;

if (collected >= 6)
{
    o27__Game.potionType = 0;
    
    if (collected > 8)
        o27__Game.potionType = 3;
    else if (collected > 7)
        o27__Game.potionType = 2;
    else if (collected > 6)
        o27__Game.potionType = 1;
    
    with (o27__Game)
        event_perform(ev_other, ev_user2);
    
    o27_bgCat.potionType = o27__Game.potionType;
    o27_bgCat.collectTimer = o27_bgCat.collectTimerMax;
    o27_bgCat.alarm[0] = 1;
    collected = 0;
}

if (saved > 0)
{
    with (o27__FloorStar)
    {
        winFlash = true;
        alarm[0] = 1;
        life = 40;
    }
    
    with (o27__Game)
        alarm[2] = 40;
}
