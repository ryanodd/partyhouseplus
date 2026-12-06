if (state == 0)
{
    if (t >= 90 && (t % 6) < 3)
        draw_self();
    
    exit;
}

event_inherited();
scr31_DrawBossHUD(bossName, life, lifeMax, 5);
