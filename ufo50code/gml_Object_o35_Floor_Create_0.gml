depth = 550;

for (var i = 0; i < 4; i++)
{
    Lframe[i] = -1;
    Cframe[i] = -1;
    Rframe[i] = -1;
    
    for (var f = 0; f < 2; f++)
    {
        spriteAt[i][f] = s35_FloorHole_Dungeon;
        frameAt[i][f] = -1;
    }
}

index = 0;
spriteCheckDraw = false;
