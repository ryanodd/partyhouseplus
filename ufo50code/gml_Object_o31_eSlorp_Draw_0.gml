draw_sprite(s31_eSlorpBody, iBody, xc, yc);
draw_sprite(s31_eSlorpMouth, iMouth, xc, y + 24);
event_inherited();

for (var i = 0; i < 2; i++)
{
    for (var j = 0; j < 3; j++)
        draw_sprite(s31_eSlorpOrb, 0, xOrb[i][j], yOrb[i][j]);
}

scr31_DrawBossHUD(bossName, life, lifeMax, 10);
