if (!verify(o48_Game))
{
    instance_destroy();
    exit;
}

event_inherited();
visible = true;
hp = 1;
moveSpeed = 0.6;
damage = 0;
behavior = o48_Game.BEHAVIOR_RUN;
unshrinkTimer = 800;
pSpriteIndex = -1;
pResource = 0;
pBehavior = 0;
pDeathEvent = 0;
oHP = 1;
pMoveSpeed = 0;
pDamage = 1;
pShootDistance = 32;
pShoot4Way = 0;
pFlying = false;
