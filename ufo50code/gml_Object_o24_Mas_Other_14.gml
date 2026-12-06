if (!verify(p1))
    exit;

scrSfx(soundPlayerRevive, 80);
tBgmStart = 30;
timerActive = true;
state = 0;

with (o24_Dimmer)
    visible = false;

with (oEnemy)
{
    if (activeState == STATE_FROZEN || activeState == STATE_FROZEN_ACTIVE)
    {
        if (soulDestroy)
        {
            scrFX(s24_FxSmoke, 1/3, x, y);
            instance_destroy();
        }
        else
        {
            activeState = STATE_ACTIVE;
            depth = activeDepth;
        }
    }
}

with (o24_PlayerSoul)
    instance_destroy();

with (o24_RockDropper)
{
    if (state == 10)
        state = 2;
}

with (o24__eBulletPar)
{
    if (deletable)
        instance_destroy();
}

with (o24_Torch)
{
    mode = 0;
    sprite_index = s24_Torch;
    image_index = floor(image_index);
    image_speed = 0.2;
}

with (o24_bgGhosts)
    visible = false;

with (o24_bgMoon)
    image_index = 0;

with (o24_bgWaterfall)
{
    image_index = floor(image_index);
    image_speed = 0.1;
}

with (o24_bgWaterSplash)
{
    image_index = floor(image_index);
    image_speed = 0.1;
}

with (o24_bgStarsBig)
{
    image_index = floor(image_index);
    image_speed = 0.2;
}

with (o24__Spawner)
    active = true;

with (o24_mplat)
    active = true;
