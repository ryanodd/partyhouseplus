event_inherited();
STARTING_INVINCIBLE_TIME = 200;

if (verify(o49_Game))
{
    if (o49_Game.numPlayers == 2)
        STARTING_INVINCIBLE_TIME = 100;
}

invincibleTimer = STARTING_INVINCIBLE_TIME;
scrFlickerInit(id);
die = false;
claimsPowerUps = true;
