if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

var _xv = camera_get_view_x(view_get_camera(0));

if (x < (_xv - 384) || x > (_xv + 384 + 16))
    active = false;
else
    active = true;

var obj = instance_place(x, y, oJPlat__Object);

if (instance_exists(obj))
{
    if (obj.deltaY > 0 || obj.elevatorY > 0)
    {
        if (obj.elevatorY <= 0)
            scr29_EnemyHit(99, true);
        else
            scr29_EnemyHit(99, false);
        
        exit;
    }
}

if (collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom, o29_EnemyRoller, 0, 1))
    faceDirection = LEFT;

if (collision_rectangle(bbox_left, bbox_top, bbox_left - 1, bbox_bottom, o29_EnemyRoller, 0, 1))
    faceDirection = RIGHT;

if (collision_rectangle(bbox_right, bbox_top, bbox_right + 1, bbox_bottom, o29_SpikesLeft, 0, 1))
    faceDirection = LEFT;

if (collision_rectangle(bbox_left, bbox_top, bbox_left - 1, bbox_bottom, o29_SpikesRight, 0, 1))
    faceDirection = RIGHT;

if (active)
    event_inherited();

if (!onGround)
    deltaX = 0;

if (active)
{
    explodeTimer++;
    
    if (explodeTimer > EXPLODE_READY)
    {
        MOVE_SPEED = 0;
        image_speed = 0;
    }
    
    if (explodeTimer > EXPLODE_GO)
    {
        with (o29_Game)
            scrSfx(soundExplosion, 60);
        
        x = scrQuantize(x, 16);
        y = scrQuantize(y, 16);
        instance_create(x - 16, y - 32, o29_ExplosionSmallEnemy);
        instance_create(x, y - 32, o29_ExplosionSmallEnemy);
        instance_create(x + 16, y - 32, o29_ExplosionSmallEnemy);
        instance_create(x - 32, y - 16, o29_ExplosionSmallEnemy);
        instance_create(x - 16, y - 16, o29_ExplosionSmallEnemy);
        instance_create(x, y - 16, o29_ExplosionSmallEnemy);
        instance_create(x + 16, y - 16, o29_ExplosionSmallEnemy);
        instance_create(x + 32, y - 16, o29_ExplosionSmallEnemy);
        instance_create(x - 32, y, o29_ExplosionSmallEnemy);
        instance_create(x - 16, y, o29_ExplosionSmallEnemy);
        instance_create(x, y, o29_ExplosionSmallEnemy);
        instance_create(x + 16, y, o29_ExplosionSmallEnemy);
        instance_create(x + 32, y, o29_ExplosionSmallEnemy);
        instance_create(x - 32, y, o29_ExplosionSmallEnemy);
        instance_create(x - 16, y, o29_ExplosionSmallEnemy);
        instance_create(x, y, o29_ExplosionSmallEnemy);
        instance_create(x + 16, y, o29_ExplosionSmallEnemy);
        instance_create(x + 32, y, o29_ExplosionSmallEnemy);
        instance_create(x - 32, y + 16, o29_ExplosionSmallEnemy);
        instance_create(x - 16, y + 16, o29_ExplosionSmallEnemy);
        instance_create(x, y + 16, o29_ExplosionSmallEnemy);
        instance_create(x + 16, y + 16, o29_ExplosionSmallEnemy);
        instance_create(x + 32, y + 16, o29_ExplosionSmallEnemy);
        instance_create(x - 16, y + 32, o29_ExplosionSmallEnemy);
        instance_create(x, y + 32, o29_ExplosionSmallEnemy);
        instance_create(x + 16, y + 32, o29_ExplosionSmallEnemy);
        scr29_Explode(s29_EnemyPart);
        instance_destroy();
        exit;
    }
}

scr29_Swim();

if (scr29_Burn(500))
{
    scr29_EnemyHit(99, false);
    exit;
}

if (scr29_PlantInfection(200))
{
    scr29_EnemyHit(99, false);
    exit;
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
    if (!onFire && !torpedo.onFire)
    {
        scr29_EnemyHit(99, true);
        exit;
    }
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

if (y >= o29_Game.botY)
{
    with (origin)
        timer = -100;
    
    instance_destroy();
    exit;
}

var player = instance_place(x, y, o29_Player);

if (instance_exists(player))
{
    if (!player.onFire && !onFire && !player.invincibility)
        o29_Game.hp--;
}
