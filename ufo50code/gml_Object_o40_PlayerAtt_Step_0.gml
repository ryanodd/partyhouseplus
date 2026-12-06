var bubble = instance_place(x, y, o40_Bubble);

if (verify(bubble))
{
    with (o40_Mas)
    {
        if (itemBank[ITEM_PIN])
        {
            with (bubble)
                instance_destroy();
        }
    }
}

var knight = instance_place(x, y, o40_eKnight);

if (verify(knight))
{
    if (face != knight.face)
    {
        if (knight.hitId != id)
            knight.hitId = id;
    }
}

var enemy = instance_place(x, y, oEnemy);

if (verify(enemy) && attPower > 0)
{
    if (enemy.hitId != id)
    {
        if (enemy.life > attPower)
        {
            enemy.life -= attPower;
            enemy.hitId = id;
        }
        else
        {
            scrSfx(sfx_burn00, 65);
            instance_create(enemy.x, enemy.y, o40_FxFire);
            
            with (enemy)
                instance_destroy();
        }
    }
}

var cBlock = instance_place(x, y, o40_BlockCrack);

if (verify(cBlock))
{
    if (cBlock.hitId != id)
    {
        cBlock.life--;
        cBlock.hitId = id;
    }
}

var chest = instance_place(x, y, o40_Chest);

if (verify(chest))
{
    if (chest.state == 0)
    {
        chest.state = 1;
        chest.image_index = 1;
    }
}
