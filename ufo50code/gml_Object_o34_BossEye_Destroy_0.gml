muteBGM();
mute(sfx_special_loop00);
scrSfx(sfx_die05, 89);

if (instance_exists(o34_Mas))
{
    o34_Mas.scroll = false;
    o34_Mas.state = 80;
}

if (instance_exists(o34_BossMas))
    o34_BossMas.state = 20;

with (o34_BossPlat)
{
    if (state == 1)
    {
        var ghost = instance_create(x + 16 + 8, (y - 16) + 8, o34_BonusGhost);
        ghost.worth = 100;
        ghost.aCol = 2;
        ghost.yBoost = 0;
        ghost.t = -1000;
        ghost = instance_create(x + 32 + 8, (y - 16) + 8, o34_BonusGhost);
        ghost.worth = 100;
        ghost.aCol = 2;
        ghost.yBoost = 0;
        ghost.t = -1000;
        ghost = instance_create(x + 8, y + 16 + 8, o34_BonusGhost);
        ghost.worth = 100;
        ghost.aCol = 2;
        ghost.yBoost = 0;
        ghost.t = -1000;
        ghost = instance_create(x + 16 + 8, y + 16 + 8, o34_BonusGhost);
        ghost.worth = 100;
        ghost.aCol = 2;
        ghost.yBoost = 0;
        ghost.t = -1000;
    }
}

with (o34_eFishEgg)
    instance_destroy();

with (o34_eFish)
    instance_destroy();

with (o34_eOrb)
    instance_destroy();

with (o34_eOrbB)
    instance_destroy();

with (o34_eBullet2)
    instance_destroy();
