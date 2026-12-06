if (global.g06_game_state != UnknownEnum.Value_100 && z == 0 && zVel == 0 && !global.textboxExists)
{
    ballDir = point_direction(other.x, other.y, x, y);
    ballSpeed = 0.5;
    zVel = 2;
    
    if (o06__Game.tee1 && o06__Game.tee2 && o06__Game.tee3 && o06__Game.tee4)
    {
        global.g06_game_state = UnknownEnum.Value_100;
        o06__Game.tee1 = false;
        o06__Game.tee2 = false;
        o06__Game.tee3 = false;
        o06__Game.tee4 = false;
        scrDrawTextBoxExSplit(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, scrString("holy_tee_complete"), 33, 3);
        muteBGM();
    }
    else
    {
        scrDrawTextBoxExSplit(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, scrString("holy_tee_inspect"), 33, 3);
    }
}

enum UnknownEnum
{
    Value_100 = 100
}
