if (o15_Game.iMagnet > 0)
{
    scrSfx(sfx_coin00, 60);
    o15_Game.coins += 1;
    o15_Game.moneyCollected += 1;
    
    with (other)
        instance_destroy();
}
