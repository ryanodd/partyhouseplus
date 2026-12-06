function scr05_GetPieceSprite(arg0)
{
    var returnSprite = -1;
    
    if (arg0 == PIECE_DETONATOR)
        returnSprite = s05_Det;
    
    if (arg0 == PIECE_DEMON_MINOR)
        returnSprite = s05_DemonMinor;
    
    if (arg0 == PIECE_DEMON_MAJOR)
        returnSprite = s05_DemonMajor;
    
    if (arg0 == PIECE_DEMON_ELDER)
        returnSprite = s05_DemonElder;
    
    if (arg0 == PIECE_BOSS)
        returnSprite = s05_BossDemon;
    
    if (arg0 == PIECE_TOWNIE)
    {
        returnSprite = ds_list_find_value(o05_Game.townieBag, o05_Game.townieAlt);
        o05_Game.townieAlt++;
        
        if (o05_Game.townieAlt >= ds_list_size(o05_Game.townieBag))
        {
            o05_Game.townieAlt = 0;
            scrShuffle(townieBag);
        }
    }
    
    if (arg0 == PIECE_HOLE)
        returnSprite = s05_Hole;
    
    if (arg0 == PIECE_BOMB)
        returnSprite = s05_Bomb;
    
    if (arg0 == PIECE_PLUS)
        returnSprite = s05_Plus;
    
    if (arg0 == PIECE_CROSS)
        returnSprite = s05_Cross;
    
    if (arg0 == PIECE_TOAD)
        returnSprite = s05_Toad;
    
    if (arg0 == PIECE_STRAWMAN_D)
        returnSprite = s05_StrawManD;
    
    if (arg0 == PIECE_STRAWMAN_L)
        returnSprite = s05_StrawManL;
    
    if (arg0 == PIECE_STRAWMAN_U)
        returnSprite = s05_StrawManU;
    
    if (arg0 == PIECE_STRAWMAN_R)
        returnSprite = s05_StrawManR;
    
    if (arg0 == PIECE_SNAKE_H)
        returnSprite = s05_SnakeHorz;
    
    if (arg0 == PIECE_SNAKE_V)
        returnSprite = s05_SnakeVert;
    
    if (arg0 == PIECE_CANNON_D)
        returnSprite = s05_CannonD;
    
    if (arg0 == PIECE_CANNON_L)
        returnSprite = s05_CannonL;
    
    if (arg0 == PIECE_CANNON_U)
        returnSprite = s05_CannonU;
    
    if (arg0 == PIECE_CANNON_R)
        returnSprite = s05_CannonR;
    
    if (arg0 == PIECE_ROCKET)
        returnSprite = s05_Rocket;
    
    if (arg0 == PIECE_ROCKET_ALT)
        returnSprite = s05_RocketAlt;
    
    if (arg0 == PIECE_ROCKET_PAD)
        returnSprite = s05_RocketPad;
    
    if (arg0 == PIECE_ROCKET_PAD_ALT)
        returnSprite = s05_RocketPadAlt;
    
    if (arg0 == PIECE_CULTIST)
        returnSprite = s05_Cultist;
    
    return returnSprite;
}
