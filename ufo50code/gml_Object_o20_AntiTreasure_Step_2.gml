if (!verify(o20_Game))
    exit;

depth = 500 - y;
image_index = count - 1;

if (antiVortex)
{
    antiVortex--;
    image_index = (round(antiVortex / 8) % 2) + 2;
    
    if (antiVortex == 0)
    {
        instance_destroy();
        
        with (o20_Game)
            scrSfx(soundEggAppear, 80);
        
        var newEgg = scr20_CreateBoard(PIECE_ENEMY, xPos, yPos);
        
        with (newEgg)
        {
            if (o20_Game.numPlayers == 1)
                level = ENEMY_EGG;
            else
                level = ENEMY_QUEEN;
            
            family = BLUE;
            myPower = POWER_ANTI_TREASURE;
            xPos = other.xPos;
            yPos = other.yPos;
        }
        
        with (o20_Game)
            scr20_EnemyFXOngoing();
    }
}
