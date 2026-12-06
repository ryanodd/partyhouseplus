timer++;
image_speed = 0.7;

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
        scrFX(s41_Explosion, 1/3, explodeX, explodeY);
        scr41_CreateShrapnel(sprite_index, image_index, explodeX, explodeY, -3, -3);
        scr41_CreateShrapnel(sprite_index, image_index, explodeX, explodeY, 3, -3);
    }
    
    instance_destroy();
    
    with (global.mmBoss)
        instance_destroy();
    
    global.mmBoss = instance_create(0, 0, o41_StructBoss);
    instance_create(x - 8, y - 8, o41_UpgradeChitin);
    
    with (o41__Pickup)
    {
        if (collision_rectangle(1696, 672, 1792, 704, id, 0, 0))
            instance_destroy();
    }
}
