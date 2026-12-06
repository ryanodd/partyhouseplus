if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

if (faceDirection == RIGHT)
    x += 2.5;

if (faceDirection == LEFT)
    x -= 2.5;

if (scr29_Burn(240))
{
    scr29_EnemyHit(99, false);
    exit;
}

var obj = instance_place(x, y, oJPlat__Object);

if (instance_exists(obj))
{
    if (obj.deltaY > 0 || obj.elevatorY > 0)
    {
        scr29_EnemyHit(99, true);
        exit;
    }
}

var wall = instance_place(x, y, oJPlat___Wall);

if (instance_exists(wall))
{
    if (wall.id != origin)
    {
        scr29_Explode(s29_EnemyPart);
        instance_destroy();
        exit;
    }
}

var spikes = instance_place(x, y, o29_SpikesLeft);

if (!instance_exists(spikes))
    spikes = instance_place(x, y, o29_SpikesRight);

if (instance_exists(spikes))
{
    scr29_Explode(s29_EnemyPart);
    instance_destroy();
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

obj = instance_place(x, y, oJPlat__Object);

if (instance_exists(obj))
{
    if (obj.deltaY > 0 || obj.elevatorY > 0)
    {
        scr29_EnemyHit(99, true);
        exit;
    }
}

var _xv = camera_get_view_x(view_get_camera(0));

if (x > (_xv + 384 + 384) || x < (_xv - 384))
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
