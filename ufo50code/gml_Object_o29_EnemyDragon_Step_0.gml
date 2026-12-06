if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

if (!scrOnScreenEx(16))
    exit;

repeat (2)
{
    var obj = instance_place(x, y, oJPlat__Object);
    
    if (instance_exists(obj))
    {
        if (obj.deltaY > 0 || obj.elevatorY > 0)
        {
            if (scr29_EnemyHit(1, true))
            {
                exit;
            }
            else
            {
                with (obj)
                {
                    scr29_Explode(s29_BodyPartStone);
                    instance_destroy();
                }
            }
        }
    }
}

event_inherited();
timer++;

if (state == FLOATING)
{
    scrJTopDown_Accelerate(id, 0, 0, 1, false);
    
    if (scrOnScreenEx(0))
    {
        if (instance_exists(o29_Player))
        {
            if (point_distance(x, y, o29_Player.x, o29_Player.y) <= 160)
            {
                target = o29_Player;
                state = CHASING;
                timer = 0;
                chaseTimer = 0;
            }
        }
        
        var body = collision_circle(x, y, 120, o29_PlayerDeadNoPlat, 0, 0);
        
        if (!instance_exists(body))
            body = collision_circle(x, y, 120, o29_PlayerDead, 0, 0);
        
        if (!instance_exists(body))
            body = collision_circle(x, y, 120, o29_TorpedoCrashed, 0, 0);
        
        if (instance_exists(body))
        {
            var bodyIsBlocked = false;
            
            if (collision_line(x, y, body.x, body.y - 8, oJPlat___Wall, 0, 1))
                bodyIsBlocked = true;
            
            var bodyIsTaken = false;
            
            with (o29_EnemyDragon)
            {
                if (target == body && id != other.id)
                    bodyIsTaken = true;
            }
            
            if (!bodyIsBlocked && !bodyIsTaken)
            {
                state = CHASING;
                target = body;
                timer = 0;
                chaseTimer = 0;
            }
        }
    }
}

if (state == CHASING)
{
    chaseTimer++;
    
    if (timer >= 50)
    {
        timer = 0;
        
        if (instance_exists(target))
        {
            var aimDirection = scrJTopDown_AimAt(id, target.x, target.y, 2);
            var midX = (x + target.x) / 2;
            var midY = (y + target.y) / 2;
            
            if (instance_place(midX, midY, oJPlat___Wall))
                aimDirection += scrChoose(-1, 1);
            
            scrJTopDown_Accelerate(id, aimDirection, 1, 1, false);
        }
        else
        {
            target = -4;
            state = FLOATING;
            timer = 0;
        }
    }
    
    if (chaseTimer >= 800)
    {
        target = -4;
        state = FLOATING;
        timer = 0;
        chaseTimer = 0;
    }
    
    var body = collision_circle(x, y, 10, o29_PlayerDeadNoPlat, 0, 0);
    
    if (!instance_exists(body))
        body = collision_circle(x, y, 10, o29_PlayerDead, 0, 0);
    
    if (!instance_exists(body))
        body = collision_circle(x, y, 10, o29_TorpedoCrashed, 0, 0);
    
    if (instance_exists(body))
    {
        var bodyIsTaken = false;
        
        with (o29_EnemyDragon)
        {
            if (target == body && id != other.id)
                bodyIsTaken = true;
        }
        
        if (!bodyIsTaken)
        {
            state = EATING;
            target = body;
            timer = 0;
        }
    }
}

if (state == EATING)
{
    scrJTopDown_Accelerate(id, 0, 0, 1, false);
    
    if (instance_exists(target))
    {
        var tY = target.y;
        
        if (target.object_index == o29_TorpedoCrashed)
            tY -= 8;
        else if (instance_position(target.x, target.y + 8, o29__Water))
            tY -= 4;
        
        if (abs(x - target.x) > 1 || abs(y - tY) > 1)
        {
            var aimDirection = scrJTopDown_AimAt(id, target.x, tY, 2);
            scrJTopDown_Accelerate(id, aimDirection, 0.5, 1, false);
        }
    }
    
    if (timer >= 350 || !instance_exists(target))
    {
        with (target)
            instance_destroy();
        
        state = FLOATING;
        target = false;
        timer = 0;
        
        while (collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom, oJPlat___Wall, 0, 1))
            x--;
        
        while (collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom, oJPlat___Wall, 0, 1))
            x++;
        
        aX = x;
    }
}

if (instance_place(x, y, o29__Water))
    drownTimer++;

if (drownTimer >= 64)
{
    scr29_EnemyHit(99, true);
    exit;
}

if (scr29_Burn(120))
{
    scr29_Explode(s29_EnemyPart);
    instance_destroy();
    exit;
}

if (collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 4, oJPlat___Wall, 0, 1))
    onGround = true;
else
    onGround = false;

if (scr29_PlantInfection(200))
{
    scr29_Explode(s29_EnemyPart);
    instance_destroy();
    exit;
}

if (hurtTimer)
    hurtTimer--;

if (!hurtTimer)
{
    var explode = instance_place(x, y, o29__ExplosionBig);
    
    if (instance_exists(explode))
    {
        var damageDone, playerGetsCredit;
        
        if (explode.madeByPlayer)
        {
            playerGetsCredit = true;
            damageDone = 1;
        }
        else
        {
            playerGetsCredit = false;
            damageDone = 99;
        }
        
        if (scr29_EnemyHit(damageDone, playerGetsCredit))
            exit;
    }
    
    var torpedo = instance_place(x, y, o29_Torpedo);
    
    if (instance_exists(torpedo))
    {
        if (!onFire && !torpedo.onFire)
        {
            if (scr29_EnemyHit(1, true))
            {
                exit;
            }
            else
            {
                with (torpedo)
                {
                    if (controller == 1)
                        scr29_Explode(s29_BodyPart);
                    else
                        scr29_Explode(s29_BodyPart2);
                    
                    instance_destroy();
                }
            }
        }
    }
    
    var block = instance_place(x, y, o29_PlayerTurnToStone);
    
    if (instance_exists(block))
    {
        if (block.deltaY > 0)
        {
            if (scr29_EnemyHit(1, true))
            {
                exit;
            }
            else
            {
                with (block)
                {
                    scr29_Explode(s29_BodyPartStone);
                    instance_destroy();
                }
            }
        }
    }
}

var player = instance_place(x, y, o29_Player);

if (instance_exists(player))
{
    if (!player.onFire && !onFire && state != EATING && !player.invincibility)
        o29_Game.hp--;
}
