if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

if (instance_place(x + 1, y, o29_SpikesLeft))
    faceDirection = LEFT;

if (instance_place(x - 1, y, o29_SpikesRight))
    faceDirection = RIGHT;

var obj = instance_place(x, y, oJPlat__Object);

if (obj != -4)
{
    if (obj.deltaY > 0 || obj.elevatorY > 0)
    {
        scr29_EnemyHit(99, true);
        exit;
    }
}

scrJPlat_UpdateObject();
scrJPlat_UpdatePatroller();
var _viewx = camera_get_view_x(view_get_camera(0));

if (x < (_viewx - 384) || x > (_viewx + 768))
    exit;

scr29_Swim();

if (inWater)
    drownTimer++;

if (drownTimer >= 64)
{
    scr29_EnemyHit(99, true);
    exit;
}

if (scr29_Burn(160))
{
    scr29_EnemyHit(99, true);
    exit;
}

if (scr29_PlantInfection(200))
{
    scr29_EnemyHit(99, true);
    exit;
}

var explode = instance_place(x, y, o29__ExplosionBig);

if (explode != -4)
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

if (torpedo != -4)
{
    if (!onFire && !torpedo.onFire)
    {
        scr29_EnemyHit(99, true);
        exit;
    }
}

var block = instance_place(x, y, o29_PlayerTurnToStone);

if (block != -4)
{
    if (block.deltaY > 0)
    {
        scr29_EnemyHit(99, true);
        exit;
    }
}

if (y >= o29_Game.botY)
{
    instance_destroy();
    exit;
}

var player = instance_place(x, y, o29_Player);

if (player != -4)
{
    if (!player.onFire && !onFire && !player.invincibility)
        o29_Game.hp--;
}
