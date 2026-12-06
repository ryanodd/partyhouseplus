if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

if (!instance_place(x, y, o29__Water) || instance_place(x, y, oJPlat___Wall))
{
    scr29_EnemyHit(99, true);
    exit;
}

if (!scrOnScreenEx(48))
    exit;

var obj = instance_place(x, y, oJPlat__Object);

if (instance_exists(obj))
{
    if (obj.deltaY > 0 || obj.elevatorY > 0)
    {
        scr29_EnemyHit(99, true);
        exit;
    }
}

event_inherited();
timer++;

if (timer == 1)
{
    var collideFish = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, o29_EnemyFish, 0, 1);
    
    if (instance_exists(collideFish))
    {
        var aimDirection = scrJTopDown_AimAt(id, collideFish.x, collideFish.y, 8);
        aimDirection += 4;
        
        if (aimDirection > 8)
            aimDirection -= 8;
        
        scrJTopDown_Accelerate(id, aimDirection, 0.5, 1, false);
    }
    else if (instance_exists(o29_Player))
    {
        var playerWater = -4;
        
        with (o29_Player)
            playerWater = instance_place(x, y, o29__Water);
        
        var fishWater = instance_place(x, y, o29__Water);
        
        if (playerWater == fishWater && scrOnScreenEx(0))
        {
            var aimDirection = scrJTopDown_AimAt(id, o29_Player.x, o29_Player.y, 0);
            scrJTopDown_Accelerate(id, aimDirection, 0.5, 1, false);
        }
        else
        {
            var aimDirection = scrIRandomRange(1, 8);
            scrJTopDown_Accelerate(id, aimDirection, 0.25, 1, false);
        }
    }
    else
    {
        var aimDirection = scrIRandomRange(1, 8);
        scrJTopDown_Accelerate(id, aimDirection, 0.5, 1, false);
    }
}

if (timer >= changeTime)
{
    timer = 0;
    changeTime = 40;
}

var explode = instance_place(x, y, o29__ExplosionBig);

if (instance_exists(explode))
{
    if (explode.madeByPlayer)
    {
        scr29_EnemyHit(99, true);
        exit;
    }
    else
    {
        scr29_EnemyHit(99, false);
        exit;
    }
}

var torpedo = instance_place(x, y, o29_Torpedo);

if (instance_exists(torpedo))
{
    scr29_EnemyHit(99, true);
    exit;
}

var block = instance_place(x, y, o29_PlayerTurnToStone);

if (instance_exists(block))
{
    if (block.deltaY > 0)
    {
        scr29_EnemyHit(99, true);
        exit;
    }
}

if (hp > 0 && collision_rectangle(bbox_left + 2, bbox_top + 2, bbox_right - 2, bbox_bottom - 2, o29_Player, false, false))
{
    if (instance_exists(o29_Player))
    {
        if (!o29_Player.invincibility)
        {
            with (o29_Game)
                scrSfx(soundEaten, 50);
            
            timer = -80;
            deltaX = 0;
            deltaY = 0;
            image_index = 0;
            eatPlayer = o29_Game.currPlayer;
            
            with (o29_Player)
                instance_destroy();
        }
    }
}
