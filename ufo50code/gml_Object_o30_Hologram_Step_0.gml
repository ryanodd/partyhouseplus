if (!verify(o30_Game))
    exit;

scrGetInput(o30_Game.controller - 1);

if ((holdLeft || holdRight || holdUp || holdDown) && !dashTimer)
{
    cmdItem = false;
    
    for (var i = 0; i <= 4; i++)
        cmdItem[i] = false;
    
    if (holdRight)
        cmdItem[PRESS_RIGHT] = true;
    
    if (holdUp)
        cmdItem[PRESS_UP] = true;
    
    if (holdLeft)
        cmdItem[PRESS_LEFT] = true;
    
    if (holdDown)
        cmdItem[PRESS_DOWN] = true;
    
    if (fire1)
        cmdItem[PRESS_FIRE] = true;
    
    ds_list_insert(cmdList, 0, cmdItem);
    var cmd = ds_list_find_value(cmdList, ds_list_size(cmdList) - 1);
    ds_list_delete(cmdList, ds_list_size(cmdList) - 1);
    scrInputClear();
    
    if (cmd[PRESS_RIGHT])
        holdRight = true;
    
    if (cmd[PRESS_UP])
        holdUp = true;
    
    if (cmd[PRESS_LEFT])
        holdLeft = true;
    
    if (cmd[PRESS_DOWN])
        holdDown = true;
    
    if (cmd[PRESS_FIRE])
        fire1 = true;
}
else
{
    scrInputClear();
}

event_inherited();

if (!fire1)
{
    if (moveDirection != 0)
        faceDirection = moveDirection;
}

hoverY = round(3 * dsin(2 * timer++));

if (faceDirection == RIGHT)
{
    fireX = 26;
    fireY = 22;
}

if (faceDirection == UP_RIGHT)
{
    fireX = 24;
    fireY = 19;
}

if (faceDirection == UP)
{
    fireX = 20;
    fireY = 4;
}

if (faceDirection == UP_LEFT)
{
    fireX = 7;
    fireY = 19;
}

if (faceDirection == LEFT)
{
    fireX = 5;
    fireY = 22;
}

if (faceDirection == DOWN_LEFT)
{
    fireX = 12;
    fireY = 23;
}

if (faceDirection == DOWN)
{
    fireX = 18;
    fireY = 24;
}

if (faceDirection == DOWN_RIGHT)
{
    fireX = 23;
    fireY = 23;
}

fireY += hoverY;

if (dashTimer)
{
    dashTimer--;
    disableMovement = true;
    
    if (dashTimer == 0)
        disableMovement = false;
    
    scrJTopDown_Accelerate(id, dashDir, 3, true, 4);
}

if (hurtTimer)
    hurtTimer--;

var enemy = instance_place(x, y, o30__Enemy);

if (verify(enemy) && !hurtTimer)
{
    if (enemy.spawnTimer == 0)
    {
        hp -= enemy.damage;
        hurtTimer = 30;
    }
}

var dashThru = -4;

with (o30__Enemy)
{
    if (!hurtTimer && rectangle_in_rectangle(x + SHOT_MASK_LEFT, y + SHOT_MASK_TOP, x + SHOT_MASK_RIGHT, y + SHOT_MASK_BOT, other.x + other.SHOT_MASK_LEFT, other.y + other.SHOT_MASK_TOP, other.x + other.SHOT_MASK_RIGHT, other.y + other.SHOT_MASK_BOT))
        dashThru = id;
}

if (verify(dashThru) && dashTimer)
{
    dashThru.hp -= 10;
    dashThru.hurtTimer = 8;
}

var projectile = collision_rectangle(x + SHOT_MASK_LEFT, y + SHOT_MASK_TOP, x + SHOT_MASK_RIGHT, y + SHOT_MASK_BOT, o30_EnemyProjectile, 0, 0);

if (verify(projectile) && !hurtTimer)
{
    hp -= projectile.damage;
    hurtTimer = 30;
    
    with (projectile)
        instance_destroy();
}

var EXPLOSION_GRACE = 2;
var explosion = collision_rectangle(x + SHOT_MASK_LEFT + EXPLOSION_GRACE, y + SHOT_MASK_TOP + EXPLOSION_GRACE, (x + SHOT_MASK_RIGHT) - EXPLOSION_GRACE, (y + SHOT_MASK_BOT) - EXPLOSION_GRACE, o30_ExplosionRound, 0, 0);

if (verify(explosion) && !hurtTimer)
{
    hp -= explosion.damage;
    hurtTimer = 30;
}

if (hp <= 0)
{
    with (o30_Player)
        CLONE = false;
    
    instance_create(x, y, o30_DroneDie);
    instance_destroy();
}
