if (!canExit)
    exit;

if (!instance_exists(o09__Game))
    exit;

muteBGM();

with (o09__Game)
    scrSfx(soundTransition, 80);

scr09_StoreWeapons();

if (instance_exists(oGame))
    oGame.fadeOut = true;

canExit = false;

if (other.carrying)
{
    with (other)
    {
        if (faceLeft)
            scr09_DropItem(0, 0, id, itemHP, x, y, 48, 1, 0, 0, 0.25);
        else
            scr09_DropItem(0, 0, id, itemHP, x, y, 48, -1, 0, 0, 0.25);
        
        carrying = false;
        itemType = -1;
    }
}
