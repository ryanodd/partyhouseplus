if (scr07_CheckDrawOkay())
    exit;

draw_sprite(s07_eBossX_TentacleB, image_index, x, y);

if (electric && scrIRandom(3) >= 1)
    draw_sprite(s07_eElecWeak, current_time div 20, x - 16, y - 12);

if (electric && scrIRandom(3) >= 1)
    draw_sprite(s07_eElecWeak, current_time div 20, x - 16, y - 4);

if (electric && scrIRandom(3) >= 1)
    draw_sprite(s07_eElec, (current_time div 100) + ((x / 16) % 4), x - 16, y - 8);
