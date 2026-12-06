if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

if (instance_place(x, y, o29__Water))
    drownTimer++;

if (drownTimer >= 120)
{
    scr29_EnemyHit(99, true);
    exit;
}

if (!scrOnScreenEx(96))
    exit;

if (instance_place(x + 1, y, o29_SpikesLeft))
    faceDirection = LEFT;

if (instance_place(x - 1, y, o29_SpikesRight))
    faceDirection = RIGHT;

if (collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom, o29_EnemyRammer, 0, 1))
    faceDirection = LEFT;

if (collision_rectangle(bbox_left - 1, bbox_top, bbox_left, bbox_bottom, o29_EnemyRammer, 0, 1))
    faceDirection = RIGHT;

repeat (3)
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

scrJPlat_UpdateObject();
scrJPlat_UpdatePatroller();

if (mode == CHASE)
{
    if (instance_exists(o29_Player))
    {
        if (x <= o29_Player.x)
            faceDirection = RIGHT;
        else
            faceDirection = LEFT;
        
        deltaX += (MOVE_ACCELERATION * faceDirection);
        
        if (deltaX >= (MOVE_SPEED * 4))
            deltaX = MOVE_SPEED * 4;
        
        if (deltaX <= (-MOVE_SPEED * 4))
            deltaX = -MOVE_SPEED * 4;
    }
}

if (instance_exists(o29_Player))
{
    if (collision_line(x, y, o29_Player.x, y, o29_Player, false, true) && !collision_line(x, y, o29_Player.x, y, o29_Block, false, true) && !collision_line(x, y, o29_Player.x, y, o29_SmallBlock, false, true) && o29_Player.onGround && !onFire)
    {
        sightTimer = 40;
        mode = CHASE;
    }
    else
    {
        sightTimer--;
        
        if (sightTimer <= 0)
            mode = PATROL;
    }
}
else
{
    mode = PATROL;
}

scr29_Swim();

if (scr29_Burn(120))
{
    scr29_EnemyHit(99, true);
    exit;
}

if (scr29_PlantInfection(200))
{
    scr29_EnemyHit(99, true);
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

if (y >= o29_Game.botY)
{
    instance_destroy();
    exit;
}

var player = instance_place(x, y, o29_Player);

if (instance_exists(player))
{
    if (!player.onFire && !onFire && !player.invincibility)
        o29_Game.hp--;
}
