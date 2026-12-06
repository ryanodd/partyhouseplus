if (hurtTimer && (round(hurtTimer / 8) % 2) == 0)
    scrSpriteColored(s29_BossMonster, imageBird, x, y, 1, 1, 16777215);
else
    draw_sprite(s29_BossMonster, imageBird, x, y);

if (hurtTimer2 && (round(hurtTimer2 / 8) % 2) == 0 && hurtType == HURT_FIRE)
    scrSpriteColored(s29_BossMonster, imageMan, x, y, 1, 1, global.palette[3]);
else if (hurtTimer2 && (round(hurtTimer2 / 8) % 2) == 0 && hurtType == HURT_PLANT)
    scrSpriteColored(s29_BossMonster, imageMan, x, y, 1, 1, global.palette[11]);
else if (hurtTimer2 && (round(hurtTimer2 / 8) % 2) == 0 && hurtType == HURT_NORMAL)
    scrSpriteColored(s29_BossMonster, imageMan, x, y, 1, 1, 16777215);
else
    draw_sprite(s29_BossMonster, imageMan, x, y);
