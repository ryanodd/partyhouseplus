scrSfx(soundMinigameCoinGet, 50);
coinCount++;

if (global.g31_cheat)
{
    scrSfx(soundMinigameStarGet, 50);
}
else if (coinCount == 3)
{
    scrSfx(soundMinigameStarGet, 50);
    prize = 1;
    prizePool = 1;
    tPrize = 48;
}
else if (coinCount == 8)
{
    scrSfx(soundMinigameStarGet, 50);
    prize = 2;
    prizePool = 2;
    tPrize = 48;
}
else if (coinCount == 15)
{
    scrSfx(soundMinigameStarGet, 50);
    prize = 3;
    prizePool = 4;
    tPrize = 48;
    
    with (o31_mgCoin)
    {
        image_speed = 1;
        depth -= 100;
        state = 1;
    }
    
    with (o31_mgFloor)
        warn = false;
    
    with (oEnemy)
        instance_destroy();
    
    with (oPlayer)
    {
        death = false;
        revive = false;
        win = true;
    }
    
    state = 90;
}
