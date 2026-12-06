timer++;

if (timer == 1)
{
    with (o41_Game)
        scrSfx(soundEnemyExplode, 80);
}

image_speed = 0;
image_index = floor(timer / 4) % 3;

if ((timer % 8) == 0)
{
    explodeX = scrIRandomRange(bbox_left + 4, bboxRight() - 4);
    explodeY = scrIRandomRange(bbox_top + 4, (bboxBottom() + 40) - 4);
    scrFX(s41_Explosion, 0.3, explodeX, explodeY);
    scr41_CreateShrapnel(sprite_index, image_index, explodeX, explodeY, -3, -3);
    scr41_CreateShrapnel(sprite_index, image_index, explodeX, explodeY, 3, -3);
}

with (o41_Game)
    screenShake = 8;

with (o41_Mini)
{
    growTimer = 0;
    shrinkTimer = 0;
}

if (timer >= 240)
{
    repeat (6)
    {
        explodeX = scrIRandomRange(bbox_left + 4, bboxRight() - 4);
        explodeY = scrIRandomRange(bbox_top + 4, (bboxBottom() + 40) - 4);
        scrFX(s41_Explosion, 0.3, explodeX, explodeY);
        scr41_CreateShrapnel(sprite_index, image_index, explodeX, explodeY, -3, -3);
        scr41_CreateShrapnel(sprite_index, image_index, explodeX, explodeY, 3, -3);
    }
    
    instance_destroy();
    
    with (global.mmBoss)
        instance_destroy();
    
    global.mmBoss = instance_create(0, 0, o41_StructBoss);
}
