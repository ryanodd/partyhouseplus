scrSfx(sfx_coin00, 60);
other.dFlash = true;
other.stepped = true;
other.life -= 10;
o15_Game.coins += 1;
o15_Game.moneyCollected += 1;
instance_create(other.x + 8, other.y - 8, o15_CoinFX);
instance_destroy();
