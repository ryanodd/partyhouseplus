findNextEnemy = true;

if (!instance_exists(oEnemy))
{
    miscCount = 100;
    state = -3;
}
else
{
    with (oEnemy)
    {
        if (state == 2 && !moved && o35b__Game.findNextEnemy)
        {
            canMove = true;
            o35b__Game.findNextEnemy = false;
            o35b__Game.currChar = id;
        }
    }
    
    if (findNextEnemy)
    {
        findNextEnemy = false;
        
        with (o35b__Player)
        {
            canMove = true;
            ap = apMax;
            o35b__Game.currChar = id;
        }
        
        with (oEnemy)
        {
            moved = false;
            ap = apMax;
        }
    }
}
