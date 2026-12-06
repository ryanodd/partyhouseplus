state = -2;
miscCount = 100;

with (o35b__Player)
{
    canMove = false;
    o35b__Game.currChar = id;
}

with (oEnemy)
{
    if (pDist < 384)
        state = 2;
}
