scrInputClear();
scr38_ItemConstants();
state = 0;
t = 0;
weaponType = 0;
xx = x;
yy = y;
movDir = 0;
ySpeed = 0;
die = false;
ufoEnter = 0;
charge = 0;
yPlat = y;
airShot = false;
tShoot = 0;
bcrawldir = 90;
flash = 0;
warpDly = 0;
aBlink = true;
tArrow = 0;

if (!global.g38_item[ITEM_LEGENDARY_ARMOR])
{
    ssIdle = s38_IsaIdle;
    ssRun = s38_IsaRun;
    ssCrouch = s38_IsaCrouch;
    ssClimb = s38_IsaClimb;
    ssShoot = s38_IsaShoot;
}
else
{
    ssIdle = s38_IsaIdleB;
    ssRun = s38_IsaRunB;
    ssCrouch = s38_IsaCrouchB;
    ssClimb = s38_IsaClimbB;
    ssShoot = s38_IsaShootB;
}

sprite_index = ssIdle;
image_speed = 0;
depth = -55;
