if (disabled)
    exit;

if (xPos != o48_Game.pX || yPos != o48_Game.pY)
    exit;

event_inherited();
unshrinkTimer--;

if (unshrinkTimer <= 64)
    hurtTimer = 32;

if (unshrinkTimer <= -240)
{
    hurtTimer = 0;
    unshrinkTimer = 8000;
}

if (unshrinkTimer == 0 && !collision_rectangle(x - 16, y - 24, x + 15, y + 8, oJTopDown_Wall, 0, 1))
{
    var newEnemy = instance_create(x, y - 8, o48__Enemy);
    newEnemy.sprite_index = pSpriteIndex;
    newEnemy.visible = true;
    newEnemy.resource = pResource;
    newEnemy.behavior = pBehavior;
    newEnemy.deathEvent = pDeathEvent;
    newEnemy.hp = oHP;
    newEnemy.moveSpeed = pMoveSpeed;
    newEnemy.damage = pDamage;
    newEnemy.shootDistance = pShootDistance;
    newEnemy.shoot4Way = pShoot4Way;
    newEnemy.xPos = xPos;
    newEnemy.yPos = yPos;
    newEnemy.flying = pFlying;
    instance_destroy();
}
