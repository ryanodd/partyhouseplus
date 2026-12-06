if (!instance_exists(wheel[0]))
    exit;

if (!instance_exists(wheel[1]))
    exit;

if (state == 0)
{
    var cb = 0;
    draw_rectangle_color(1152, 1344, 1535, 1567, cb, cb, cb, cb, 0);
    exit;
}
else if (state == 1)
{
    var cb = 0;
    draw_rectangle_color(1152, 1344, 1536, 1568, cb, cb, cb, cb, 0);
    
    if (t > 60)
        draw_sprite(sprite_index, image_index + 4, xFade, yFade);
    
    exit;
}

if (life > 10)
{
    var lbar = ceil(16 * ((life - 10) / 100));
    
    for (var i = 0; i < lbar; i++)
        draw_sprite(s16_HudBoss, 0, 1456 + (4 * i), 1360);
}

scrSetFont(global.fontTall);
draw_text(1456, 1376, ENEMY_NAME);
scrSetFont(global.fontDefault);

if (state == 90 && (t % 4) > 1)
    exit;

for (var i = 0; i < 2; i++)
{
    with (wheel[i])
        draw_self();
}

if (dFlash > 0)
{
    if ((dFlash % 3) > 1)
        draw_self();
    
    dFlash--;
}
else
{
    draw_self();
}

draw_sprite_ext(s16_eBigTankBase, imgBase, xBaseB, yBaseB, 1, 1, rotBase, c_white, 1);

for (var i = 0; i < 2; i++)
    draw_sprite_ext(s16_eBigTankShoulder, imgShoulder[i], xShoulder[i], yShoulder[i], 1, 1 - (i * 2), rotShoulder[i], c_white, 1);

draw_sprite_ext(s16_eBigTankCannon, imgCannon, xCannon, yCannon, 1, 1, rotCannon, c_white, 1);

if (stateTurret == 1)
{
    if ((tTurret % 6) > 2)
        draw_sprite(s16_Bullet03, 0, xTurret[nTurret], yTurret[nTurret]);
}

if (state == 40)
{
    if (t > 30)
    {
        if ((t % 6) < 3)
            draw_sprite(s16_FxExplosion, 0, xShot - 8, yShot - 8);
    }
}
