if (!global.textboxExists && other.zVel == 0 && other.z <= 16)
{
    scrSfx(sfx_score01, 60);
    
    with (other)
    {
        ballDir = point_direction(other.x, other.y, x, y);
        ballSpeed = 0.5;
        zVel = 2;
    }
    
    var numParbots = 0;
    var numNPCs = 0;
    
    for (var i = 0; i < 15; i++)
    {
        if (o06__Game.parbot[i] != 0)
            numParbots++;
        
        if (o06__Game.npcRescue[i] != "")
            numNPCs++;
    }
    
    if (numParbots == 0 && numNPCs == 0)
        scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, scrString("bulletin_news"), scrString("bulletin_wake"), "");
    else if (numNPCs == 0)
        scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, scrString("bulletin_news"), scrStringVal("bulletin_bots", numParbots), "");
    else
        scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, scrString("bulletin_news"), scrStringVal("bulletin_bots", numParbots), scrStringVal("bulletin_rescues", numNPCs));
}
