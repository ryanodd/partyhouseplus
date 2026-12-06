function scr05_MakeExplosion(arg0, arg1, arg2)
{
    var bX = arg0;
    var bY = arg1;
    
    if (!scr05_OnBoard(bX, bY))
        return -4;
    
    var newExplosion;
    
    if (arg2 == 1)
        newExplosion = instance_create(BOARD_OFF_X + (bX * SQUARE_WIDTH), BOARD_OFF_Y + (bY * SQUARE_HEIGHT), o05_Explosion);
    else
        newExplosion = instance_create(BOARD_OFF_X + (bX * SQUARE_WIDTH), BOARD_OFF_Y + (bY * SQUARE_HEIGHT), o05_ExplosionCore);
    
    return newExplosion;
}
