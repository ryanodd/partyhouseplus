if (eatType == 0)
    draw_sprite(s01_WarriorHurt, 0, x + 8, y);
else if (eatType == 1)
    draw_sprite(s01_ArcherHurt, 0, x + 8, y);
else if (eatType == 2)
    draw_sprite(s01_ScoutHurt, 0, x + 8, y);
else if (eatType == 3)
    draw_sprite(s01_EngineerHurt, 0, x + 8, y);
else if (eatType == 4)
    draw_sprite(s01_KamikazeHurt, 0, x + 8, y);

draw_self();
