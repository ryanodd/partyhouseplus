event_inherited();
life = 2;
worth = 200;
x += 8;
xx = x;
yy = y;
xPrev = x;
yPrev = -512;
y = -512;
platNum = 0;

for (var i = 32; i < 176; i += 32)
{
    for (var j = -16; j < 32; j += 16)
    {
        if (position_meeting(xx + j, i + 16, oCliff))
        {
            xPlat[platNum] = xx + j;
            yPlat[platNum] = i;
            
            if (xPlat[platNum] == xx && yPlat[platNum] == yy)
                platPrev = platNum;
            
            platNum++;
        }
    }
}

platNum--;
