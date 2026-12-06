function scr41_GotoMicroRoom(arg0, arg1)
{
    var xx = arg0;
    var yy = arg1;
    manualMicroColors = false;
    manualMicroBG = -1;
    manualMicroPattern = false;
    
    if (atomX == 7 && atomY == 3 && room == rm41_SmallDoorknob)
        return rm41_MicroGearHead;
    
    if (xx == 136 && yy == 147 && room == rm41_SmallHouse3)
    {
        manualMicroColors[0] = 9;
        manualMicroColors[1] = 16;
        manualMicroColors[2] = 26;
        return rm41_MicroBloodCell;
    }
    
    if (interior)
        return rm41_Micro;
    
    if (xx == 6200 && yy == 2835)
        return rm41_MicroMeowvania;
    
    if (xx == 6136 && yy == 2787)
        return rm41_MicroPlas1;
    
    if (xx == 5384 && yy == 3923)
        return rm41_MicroHexagonia;
    
    if (xx == 5464 && yy == 3923)
        return rm41_MicroHexagoria;
    
    if (xx == 4920 && yy == 3923)
        return rm41_MicroHex1;
    
    if (xx == 2968 && yy == 3923)
        return rm41_MicroHex2;
    
    if (xx == 584 && yy == 3155)
        return rm41_MicroAlgaea;
    
    if (xx == 536 && yy == 2707)
        return rm41_MicroDeadAlgeans;
    
    if (xx == 232 && yy == 2851)
        return rm41_MicroAlgHermit;
    
    if (xx == 4088 && yy == 1619)
        return rm41_MicroMoldovia;
    
    if (xx == 1144 && yy == 1331)
    {
        if (lampOn)
            return rm41_MicroLamptopia;
        else
            return rm41_MicroLamptopiaDark;
    }
    
    if (xx == 5480 && yy == 2003)
        return rm41_MicroLostLampian;
    
    if (xx == 5464 && yy == 899)
        return rm41_MicroLamp1;
    
    if (xx == 1240 && yy == 1299)
    {
        for (var i = 0; i < 8; i++)
        {
            for (var j = 0; j < 3; j++)
                microPattern[i][j] = 27;
        }
        
        return rm41_MicroLamp2;
    }
    
    if (xx == 1304 && yy == 963)
        return rm41_MicroLamp3;
    
    if (xx == 5032 && yy == 899)
        return rm41_MicroLamp4;
    
    if (xx == 1976 && yy == 1571)
        return rm41_MicroLamp5;
    
    if (xx == 856 && yy == 3043)
        return rm41_MicroAlgShipCenter;
    
    if (xx == 1640 && yy == 3043)
    {
        manualMicroBG = 29;
        return rm41_MicroAlgShipCenter2;
    }
    
    if (xx == 872 && yy == 1619)
        return rm41_MicroShinyDisposal;
    
    if (xx == 2312 && yy == 1619)
        return rm41_MicroMoldOutpost;
    
    if (xx == 4392 && yy == 3827)
        return rm41_MicroMoldokMyth;
    
    if (xx == 4536 && yy == 2867)
        return rm41_MicroMoldok5Eye;
    
    if (xx == 3384 && yy == 3147)
        return rm41_MicroMoldokCook;
    
    if (xx == 392 && yy == 3155)
        return rm41_MicroTardigradeLair;
    
    if (xx == 3400 && yy == 1507)
        return rm41_MicroFaceHalf;
    
    if (xx == 3480 && yy == 1507)
        return rm41_MicroFaceHalf2;
    
    if (xx == 3480 && yy == 1619)
        return rm41_MicroFaceHalf3;
    
    if (xx == 104 && yy == 3923)
        return rm41_MicroLivingShiny;
    
    if (xx == 6184 && yy == 163)
    {
        manualMicroColors[0] = 8;
        manualMicroColors[1] = 4;
        manualMicroColors[2] = 5;
        return rm41_MicroSpiderWeb;
    }
    
    if (xx == 4424 && yy == 2387)
        return rm41_MicroHeist;
    
    if (xx == 1880 && yy == 3155)
        return rm41_MicroEastAlgea;
    
    if (xx == 1816 && yy == 2243)
        return rm41_MicroAlgTeacher;
    
    if (xx == 4200 && yy == 2195)
        return rm41_MicroMoldokBook;
    
    return rm41_Micro;
}
