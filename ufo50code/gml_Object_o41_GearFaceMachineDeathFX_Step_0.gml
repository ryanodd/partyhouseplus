timer++;
image_speed = 1/3;

if (timer == 1)
{
    with (o41_Game)
        scrSfx(soundEnemyExplode, 80);
}

if ((timer % 8) == 0)
{
    explodeX = scrIRandomRange(bbox_left + 4, bboxRight() - 4);
    explodeY = scrIRandomRange(bbox_top + 4, (bboxBottom() + 40) - 4);
    scrFX(s41_Explosion, 1/3, explodeX, explodeY);
    scr41_CreateShrapnel(sprite_index, image_index, explodeX, explodeY, -3, -3);
    scr41_CreateShrapnel(sprite_index, image_index, explodeX, explodeY, 3, -3);
}

with (o41_Game)
    screenShake = 8;

with (o41_Mini)
    growTimer = 0;

global.mmHP = global.mmHPmax;

if (timer >= 240)
{
    with (o41_Game)
        futureState = STATE_GROW;
    
    global.mmBoss.hp = 0;
}
