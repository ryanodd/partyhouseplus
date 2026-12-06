function scr44_SetWave(arg0)
{
    mons = 0;
    group = 0;
    numGroups = 0;
    waveDone = false;
    
    for (var i = 0; i < 10; i++)
    {
        groupType[i] = TYPE_WEAK;
        groupNum[i] = 8;
        groupTimer[i] = 20;
    }
    
    if (o44__Game.currLevel == 0 || o44__Game.currLevel == 11 || o44__Game.currLevel == 12)
    {
        if (o44__Game.wave == 1)
            scr44_NewGroup(0, TYPE_WEAK, 4, 50);
        else if (o44__Game.wave == 2)
            scr44_NewGroup(0, TYPE_WEAK, 6, 40);
        else if (o44__Game.wave == 3)
            scr44_NewGroup(0, TYPE_WEAK, 8, 30);
        else if (o44__Game.wave == 4)
            scr44_NewGroup(0, TYPE_WEAK, 10, 20);
        else if (o44__Game.wave == 5)
            scr44_NewGroup(0, TYPE_MED, 5, 60);
    }
    else if (o44__Game.currLevel == 1)
    {
        if (o44__Game.wave == 1)
        {
            scr44_NewGroup(0, TYPE_WEAK, 4, 40);
        }
        else if (o44__Game.wave == 2)
        {
            scr44_NewGroup(0, TYPE_MED, 5, 40);
        }
        else if (o44__Game.wave == 3)
        {
            scr44_NewGroup(0, TYPE_WEAK, 10, 20);
            scr44_NewGroup(1, TYPE_MED, 10, 40);
        }
        else if (o44__Game.wave == 4)
        {
            scr44_NewGroup(0, TYPE_WEAK, 10, 20);
            scr44_NewGroup(1, TYPE_FAST, 10, 20);
        }
        else if (o44__Game.wave == 5)
        {
            scr44_NewGroup(0, TYPE_WEAK, 10, 20);
            scr44_NewGroup(1, TYPE_MED, 10, 40);
            scr44_NewGroup(2, TYPE_FAST, 20, 20);
        }
        else if (o44__Game.wave == 6)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 5, 20);
        }
        else if (o44__Game.wave == 7)
        {
            scr44_NewGroup(0, TYPE_FAST, 10, 20);
            scr44_NewGroup(1, TYPE_MED, 10, 20);
            scr44_NewGroup(2, TYPE_FAST, 10, 20);
        }
        else if (o44__Game.wave == 8)
        {
            scr44_NewGroup(0, TYPE_MED, 10, 20);
            scr44_NewGroup(1, TYPE_MED, 10, 20);
            scr44_NewGroup(2, TYPE_MED, 10, 20);
        }
        else if (o44__Game.wave == 9)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 10, 20);
            scr44_NewGroup(1, TYPE_WEAK, 20, 20);
            scr44_NewGroup(2, TYPE_FAST, 10, 20);
            scr44_NewGroup(3, TYPE_MED, 10, 20);
        }
        else if (o44__Game.wave == 10)
        {
            scr44_NewGroup(0, TYPE_MAMMOTH, 1, 20);
            scr44_NewGroup(1, TYPE_WEAK, 20, 20);
            scr44_NewGroup(2, TYPE_FAST, 10, 20);
            scr44_NewGroup(3, TYPE_ARMOR, 10, 20);
            scr44_NewGroup(4, TYPE_MED, 10, 20);
        }
    }
    else if (o44__Game.currLevel == 2)
    {
        if (o44__Game.wave == 1)
        {
            scr44_NewGroup(0, TYPE_WEAK, 6, 40);
        }
        else if (o44__Game.wave == 2)
        {
            scr44_NewGroup(0, TYPE_FAST, 8, 40);
        }
        else if (o44__Game.wave == 3)
        {
            scr44_NewGroup(0, TYPE_WEAK, 10, 20);
            scr44_NewGroup(1, TYPE_FAST, 8, 40);
        }
        else if (o44__Game.wave == 4)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 5, 60);
        }
        else if (o44__Game.wave == 5)
        {
            scr44_NewGroup(0, TYPE_FAST, 10, 40);
            scr44_NewGroup(1, TYPE_MED, 10, 20);
            scr44_NewGroup(2, TYPE_FAST, 10, 10);
        }
        else if (o44__Game.wave == 6)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 10, 40);
            scr44_NewGroup(1, TYPE_FAST, 10, 20);
        }
        else if (o44__Game.wave == 7)
        {
            scr44_NewGroup(0, TYPE_FAST, 20, 20);
            scr44_NewGroup(1, TYPE_ARMOR, 10, 20);
            scr44_NewGroup(2, TYPE_FAST, 25, 10);
        }
        else if (o44__Game.wave == 8)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 10, 20);
            scr44_NewGroup(1, TYPE_FAST, 20, 20);
            scr44_NewGroup(2, TYPE_ARMOR, 20, 20);
        }
        else if (o44__Game.wave == 9)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 20, 30);
            scr44_NewGroup(1, TYPE_FAST, 30, 20);
            scr44_NewGroup(2, TYPE_ARMOR, 30, 20);
            scr44_NewGroup(3, TYPE_FAST, 40, 10);
        }
        else if (o44__Game.wave == 10)
        {
            scr44_NewGroup(0, TYPE_MAMMOTH, 1, 20);
            scr44_NewGroup(1, TYPE_ARMOR, 30, 20);
            scr44_NewGroup(2, TYPE_FAST, 40, 20);
            scr44_NewGroup(3, TYPE_MAMMOTH, 1, 20);
        }
    }
    else if (o44__Game.currLevel == 3)
    {
        if (o44__Game.wave == 1)
        {
            scr44_NewGroup(0, TYPE_WEAK, 8, 40);
        }
        else if (o44__Game.wave == 2)
        {
            scr44_NewGroup(0, TYPE_WEAK, 10, 20);
            scr44_NewGroup(1, TYPE_MED, 5, 40);
        }
        else if (o44__Game.wave == 3)
        {
            scr44_NewGroup(0, TYPE_FAST, 20, 40);
        }
        else if (o44__Game.wave == 4)
        {
            scr44_NewGroup(0, TYPE_WEAK, 40, 20);
        }
        else if (o44__Game.wave == 5)
        {
            scr44_NewGroup(0, TYPE_MED, 20, 40);
            scr44_NewGroup(1, TYPE_FAST, 20, 20);
        }
        else if (o44__Game.wave == 6)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 8, 60);
        }
        else if (o44__Game.wave == 7)
        {
            scr44_NewGroup(0, TYPE_MED, 20, 40);
            scr44_NewGroup(1, TYPE_ARMOR, 10, 60);
            scr44_NewGroup(2, TYPE_FAST, 20, 20);
        }
        else if (o44__Game.wave == 8)
        {
            scr44_NewGroup(0, TYPE_PTERO, 5, 60);
        }
        else if (o44__Game.wave == 9)
        {
            scr44_NewGroup(0, TYPE_MED, 20, 20);
            scr44_NewGroup(1, TYPE_FAST, 30, 20);
            scr44_NewGroup(2, TYPE_ARMOR, 20, 40);
            scr44_NewGroup(3, TYPE_PTERO, 10, 40);
        }
        else if (o44__Game.wave == 10)
        {
            scr44_NewGroup(0, TYPE_FAST, 20, 20);
            scr44_NewGroup(1, TYPE_MAMMOTH, 1, 20);
            scr44_NewGroup(2, TYPE_ARMOR, 10, 40);
            scr44_NewGroup(3, TYPE_MAMMOTH, 1, 20);
        }
    }
    else if (o44__Game.currLevel == 4)
    {
        if (o44__Game.wave == 1)
        {
            scr44_NewGroup(0, TYPE_WEAK, 8, 30);
        }
        else if (o44__Game.wave == 2)
        {
            scr44_NewGroup(0, TYPE_MED, 6, 30);
            scr44_NewGroup(1, TYPE_WEAK, 12, 20);
        }
        else if (o44__Game.wave == 3)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 5, 60);
        }
        else if (o44__Game.wave == 4)
        {
            scr44_NewGroup(0, TYPE_FAST, 15, 20);
        }
        else if (o44__Game.wave == 5)
        {
            scr44_NewGroup(0, TYPE_MED, 12, 40);
            scr44_NewGroup(1, TYPE_ARMOR, 8, 40);
        }
        else if (o44__Game.wave == 6)
        {
            scr44_NewGroup(0, TYPE_MED, 15, 30);
            scr44_NewGroup(1, TYPE_ARMOR, 10, 40);
            scr44_NewGroup(2, TYPE_FAST, 20, 20);
        }
        else if (o44__Game.wave == 7)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 10, 40);
            scr44_NewGroup(1, TYPE_FAST, 20, 20);
            scr44_NewGroup(2, TYPE_ARMOR, 12, 30);
        }
        else if (o44__Game.wave == 8)
        {
            scr44_NewGroup(0, TYPE_FAST, 40, 10);
        }
        else if (o44__Game.wave == 9)
        {
            scr44_NewGroup(0, TYPE_MED, 20, 30);
            scr44_NewGroup(1, TYPE_FAST, 20, 20);
            scr44_NewGroup(2, TYPE_ARMOR, 15, 30);
            scr44_NewGroup(3, TYPE_FAST, 20, 10);
        }
        else if (o44__Game.wave == 10)
        {
            scr44_NewGroup(0, TYPE_MAMMOTH, 1, 20);
            scr44_NewGroup(1, TYPE_ARMOR, 20, 40);
            scr44_NewGroup(2, TYPE_FAST, 20, 20);
            scr44_NewGroup(3, TYPE_MAMMOTH, 2, 60);
        }
    }
    else if (o44__Game.currLevel == 5)
    {
        if (arg0 == 1)
        {
            if (o44__Game.wave == 1)
            {
                scr44_NewGroup(0, TYPE_WEAK, 4, 40);
            }
            else if (o44__Game.wave == 2)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 40);
            }
            else if (o44__Game.wave == 3)
            {
                scr44_NewGroup(0, TYPE_FAST, 5, 40);
            }
            else if (o44__Game.wave == 4)
            {
                scr44_NewGroup(0, TYPE_WEAK, 5, 40);
                scr44_NewGroup(1, TYPE_MED, 5, 40);
            }
            else if (o44__Game.wave == 5)
            {
                scr44_NewGroup(0, TYPE_WEAK, 4, 40);
                scr44_NewGroup(1, TYPE_SKEETER, 3, 120);
                scr44_NewGroup(2, TYPE_MED, 5, 20);
            }
            else if (o44__Game.wave == 6)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 40);
                scr44_NewGroup(1, TYPE_FAST, 5, 20);
            }
            else if (o44__Game.wave == 7)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 20);
                scr44_NewGroup(1, TYPE_SKEETER, 3, 120);
                scr44_NewGroup(2, TYPE_ARMOR, 5, 40);
            }
            else if (o44__Game.wave == 8)
            {
                scr44_NewGroup(0, TYPE_WEAK, 8, 20);
                scr44_NewGroup(1, TYPE_SKEETER, 5, 120);
                scr44_NewGroup(2, TYPE_FAST, 5, 20);
            }
            else if (o44__Game.wave == 9)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 5, 40);
                scr44_NewGroup(1, TYPE_SKEETER, 5, 120);
                scr44_NewGroup(2, TYPE_FAST, 10, 20);
            }
            else if (o44__Game.wave == 10)
            {
                scr44_NewGroup(0, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(1, TYPE_ARMOR, 5, 40);
                scr44_NewGroup(2, TYPE_FAST, 10, 20);
                scr44_NewGroup(3, TYPE_MED, 10, 20);
            }
        }
        else if (arg0 == 2)
        {
            if (o44__Game.wave == 1)
            {
                scr44_NewGroup(0, TYPE_WEAK, 4, 40);
            }
            else if (o44__Game.wave == 2)
            {
                scr44_NewGroup(0, TYPE_WEAK, 5, 20);
            }
            else if (o44__Game.wave == 3)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 40);
            }
            else if (o44__Game.wave == 4)
            {
                scr44_NewGroup(0, TYPE_WEAK, 5, 40);
                scr44_NewGroup(1, TYPE_FAST, 5, 20);
            }
            else if (o44__Game.wave == 5)
            {
                scr44_NewGroup(0, TYPE_WEAK, 5, 40);
                scr44_NewGroup(1, TYPE_FAST, 3, 10);
            }
            else if (o44__Game.wave == 6)
            {
                scr44_NewGroup(0, TYPE_WEAK, 5, 20);
                scr44_NewGroup(1, TYPE_SKEETER, 5, 120);
                scr44_NewGroup(2, TYPE_ARMOR, 3, 40);
            }
            else if (o44__Game.wave == 7)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 20);
                scr44_NewGroup(1, TYPE_FAST, 5, 40);
            }
            else if (o44__Game.wave == 8)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 20);
                scr44_NewGroup(1, TYPE_SKEETER, 5, 120);
                scr44_NewGroup(2, TYPE_ARMOR, 5, 40);
            }
            else if (o44__Game.wave == 9)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 5, 40);
                scr44_NewGroup(1, TYPE_WEAK, 10, 20);
                scr44_NewGroup(2, TYPE_MED, 10, 40);
            }
            else if (o44__Game.wave == 10)
            {
                scr44_NewGroup(0, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(1, TYPE_ARMOR, 5, 40);
                scr44_NewGroup(2, TYPE_FAST, 10, 20);
                scr44_NewGroup(3, TYPE_MED, 10, 20);
            }
        }
        else if (arg0 == 3)
        {
            if (o44__Game.wave == 1)
            {
                scr44_NewGroup(0, TYPE_WEAK, 1, 20);
            }
            else if (o44__Game.wave == 2)
            {
                numGroups = 0;
            }
            else if (o44__Game.wave == 3)
            {
                scr44_NewGroup(0, TYPE_SKEETER, 1, 20);
            }
            else if (o44__Game.wave == 4)
            {
                scr44_NewGroup(0, TYPE_SKEETER, 5, 40);
            }
            else if (o44__Game.wave == 5)
            {
                scr44_NewGroup(0, TYPE_WEAK, 5, 40);
            }
            else if (o44__Game.wave == 6)
            {
                scr44_NewGroup(0, TYPE_WEAK, 5, 40);
                scr44_NewGroup(1, TYPE_SKEETER, 5, 30);
            }
            else if (o44__Game.wave == 7)
            {
                scr44_NewGroup(0, TYPE_WEAK, 10, 20);
            }
            else if (o44__Game.wave == 8)
            {
                scr44_NewGroup(0, TYPE_WEAK, 10, 20);
                scr44_NewGroup(1, TYPE_SKEETER, 5, 10);
            }
            else if (o44__Game.wave == 9)
            {
                scr44_NewGroup(0, TYPE_SKEETER, 10, 10);
            }
            else if (o44__Game.wave == 10)
            {
                scr44_NewGroup(0, TYPE_WEAK, 10, 20);
                scr44_NewGroup(1, TYPE_SKEETER, 10, 10);
            }
        }
    }
    else if (o44__Game.currLevel == 6)
    {
        if (arg0 == 1)
        {
            if (o44__Game.wave == 1)
                scr44_NewGroup(0, TYPE_WEAK, 4, 40);
            
            if (o44__Game.wave == 2)
            {
                scr44_NewGroup(0, TYPE_MED, 3, 40);
            }
            else if (o44__Game.wave == 3)
            {
                scr44_NewGroup(0, TYPE_FAST, 5, 40);
            }
            else if (o44__Game.wave == 4)
            {
                scr44_NewGroup(0, TYPE_PTERO, 4, 100);
            }
            else if (o44__Game.wave == 5)
            {
                scr44_NewGroup(0, TYPE_WEAK, 4, 40);
                scr44_NewGroup(1, TYPE_MED, 5, 20);
            }
            else if (o44__Game.wave == 6)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 30);
                scr44_NewGroup(1, TYPE_FAST, 10, 20);
            }
            else if (o44__Game.wave == 7)
            {
                scr44_NewGroup(0, TYPE_MED, 10, 20);
                scr44_NewGroup(1, TYPE_ARMOR, 5, 40);
                scr44_NewGroup(2, TYPE_PTERO, 5, 30);
            }
            else if (o44__Game.wave == 8)
            {
                scr44_NewGroup(0, TYPE_FAST, 30, 20);
                scr44_NewGroup(1, TYPE_PTERO, 5, 30);
            }
            else if (o44__Game.wave == 9)
            {
                scr44_NewGroup(0, TYPE_FAST, 20, 20);
                scr44_NewGroup(1, TYPE_ARMOR, 10, 40);
                scr44_NewGroup(2, TYPE_PTERO, 5, 30);
            }
            else if (o44__Game.wave == 10)
            {
                scr44_NewGroup(0, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(1, TYPE_FAST, 20, 20);
                scr44_NewGroup(2, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(3, TYPE_PTERO, 10, 30);
            }
        }
        else if (arg0 == 2)
        {
            if (o44__Game.wave == 1)
                scr44_NewGroup(0, TYPE_WEAK, 4, 40);
            
            if (o44__Game.wave == 2)
            {
                scr44_NewGroup(0, TYPE_MED, 3, 40);
            }
            else if (o44__Game.wave == 3)
            {
                scr44_NewGroup(0, TYPE_FAST, 5, 40);
            }
            else if (o44__Game.wave == 4)
            {
                scr44_NewGroup(0, TYPE_PTERO, 4, 100);
            }
            else if (o44__Game.wave == 5)
            {
                scr44_NewGroup(0, TYPE_PTERO, 10, 100);
            }
            else if (o44__Game.wave == 6)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 5, 40);
                scr44_NewGroup(1, TYPE_FAST, 5, 20);
            }
            else if (o44__Game.wave == 7)
            {
                scr44_NewGroup(0, TYPE_MED, 10, 20);
                scr44_NewGroup(1, TYPE_PTERO, 5, 30);
                scr44_NewGroup(2, TYPE_ARMOR, 5, 40);
            }
            else if (o44__Game.wave == 8)
            {
                scr44_NewGroup(0, TYPE_PTERO, 10, 60);
                scr44_NewGroup(1, TYPE_FAST, 20, 10);
            }
            else if (o44__Game.wave == 9)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 10, 40);
                scr44_NewGroup(1, TYPE_PTERO, 10, 60);
                scr44_NewGroup(2, TYPE_FAST, 20, 10);
            }
            else if (o44__Game.wave == 10)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 10, 40);
                scr44_NewGroup(1, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(2, TYPE_FAST, 20, 10);
                scr44_NewGroup(3, TYPE_MAMMOTH, 1, 20);
            }
        }
    }
    else if (o44__Game.currLevel == 7)
    {
        if (o44__Game.wave == 1)
        {
            scr44_NewGroup(0, TYPE_WEAK, 8, 40);
        }
        else if (o44__Game.wave == 2)
        {
            scr44_NewGroup(0, TYPE_WEAK, 10, 30);
            scr44_NewGroup(1, TYPE_MED, 5, 50);
        }
        else if (o44__Game.wave == 3)
        {
            scr44_NewGroup(0, TYPE_WEAK, 12, 20);
            scr44_NewGroup(1, TYPE_FAST, 5, 20);
        }
        else if (o44__Game.wave == 4)
        {
            scr44_NewGroup(0, TYPE_MED, 5, 30);
            scr44_NewGroup(1, TYPE_FAST, 10, 20);
        }
        else if (o44__Game.wave == 5)
        {
            scr44_NewGroup(0, TYPE_WEAK, 15, 30);
            scr44_NewGroup(1, TYPE_FAST, 15, 20);
            scr44_NewGroup(2, TYPE_MED, 10, 40);
        }
        else if (o44__Game.wave == 6)
        {
            scr44_NewGroup(0, TYPE_MED, 15, 30);
            scr44_NewGroup(1, TYPE_ARMOR, 5, 40);
        }
        else if (o44__Game.wave == 7)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 10, 60);
            scr44_NewGroup(1, TYPE_FAST, 20, 30);
        }
        else if (o44__Game.wave == 8)
        {
            scr44_NewGroup(0, TYPE_MED, 20, 30);
            scr44_NewGroup(1, TYPE_ARMOR, 10, 40);
            scr44_NewGroup(2, TYPE_FAST, 30, 20);
        }
        else if (o44__Game.wave == 9)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 10, 40);
            scr44_NewGroup(1, TYPE_SKEETER, 5, 40);
            scr44_NewGroup(2, TYPE_FAST, 30, 10);
        }
        else if (o44__Game.wave == 10)
        {
            scr44_NewGroup(0, TYPE_MAMMOTH, 1, 60);
            scr44_NewGroup(1, TYPE_ARMOR, 10, 30);
            scr44_NewGroup(2, TYPE_FAST, 40, 10);
            scr44_NewGroup(3, TYPE_MAMMOTH, 2, 40);
        }
    }
    else if (o44__Game.currLevel == 8)
    {
        if (arg0 == 1)
        {
            if (o44__Game.wave == 1)
            {
                scr44_NewGroup(0, TYPE_WEAK, 4, 40);
            }
            else if (o44__Game.wave == 2)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 40);
            }
            else if (o44__Game.wave == 3)
            {
                scr44_NewGroup(0, TYPE_WEAK, 10, 30);
            }
            else if (o44__Game.wave == 4)
            {
                scr44_NewGroup(0, TYPE_PTERO, 3, 120);
            }
            else if (o44__Game.wave == 5)
            {
                scr44_NewGroup(0, TYPE_PTERO, 4, 160);
            }
            else if (o44__Game.wave == 6)
            {
                scr44_NewGroup(0, TYPE_PTERO, 5, 120);
            }
            else if (o44__Game.wave == 7)
            {
                scr44_NewGroup(0, TYPE_PTERO, 10, 160);
                scr44_NewGroup(1, TYPE_FAST, 20, 40);
            }
            else if (o44__Game.wave == 8)
            {
                scr44_NewGroup(0, TYPE_PTERO, 10, 160);
                scr44_NewGroup(1, TYPE_ARMOR, 8, 60);
            }
            else if (o44__Game.wave == 9)
            {
                scr44_NewGroup(0, TYPE_PTERO, 10, 160);
                scr44_NewGroup(1, TYPE_ARMOR, 12, 60);
            }
            else if (o44__Game.wave == 10)
            {
                scr44_NewGroup(0, TYPE_FAST, 20, 40);
                scr44_NewGroup(1, TYPE_PTERO, 15, 120);
                scr44_NewGroup(2, TYPE_MAMMOTH, 1, 40);
                scr44_NewGroup(3, TYPE_ARMOR, 6, 60);
            }
        }
        else if (arg0 == 2)
        {
            if (o44__Game.wave == 1)
            {
                scr44_NewGroup(0, TYPE_WEAK, 4, 40);
            }
            else if (o44__Game.wave == 2)
            {
                scr44_NewGroup(0, TYPE_WEAK, 5, 30);
            }
            else if (o44__Game.wave == 3)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 40);
            }
            else if (o44__Game.wave == 4)
            {
                scr44_NewGroup(0, TYPE_FAST, 8, 60);
            }
            else if (o44__Game.wave == 5)
            {
                scr44_NewGroup(0, TYPE_FAST, 20, 50);
            }
            else if (o44__Game.wave == 6)
            {
                scr44_NewGroup(0, TYPE_FAST, 20, 20);
            }
            else if (o44__Game.wave == 7)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 6, 80);
            }
            else if (o44__Game.wave == 8)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 10, 60);
                scr44_NewGroup(1, TYPE_FAST, 10, 40);
            }
            else if (o44__Game.wave == 9)
            {
                scr44_NewGroup(0, TYPE_PTERO, 5, 100);
                scr44_NewGroup(1, TYPE_FAST, 20, 20);
            }
            else if (o44__Game.wave == 10)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 10, 40);
                scr44_NewGroup(1, TYPE_MAMMOTH, 1, 40);
                scr44_NewGroup(2, TYPE_FAST, 20, 20);
                scr44_NewGroup(3, TYPE_PTERO, 5, 80);
            }
        }
        else if (arg0 == 3)
        {
            if (o44__Game.wave == 1)
            {
                scr44_NewGroup(0, TYPE_WEAK, 4, 40);
            }
            else if (o44__Game.wave == 2)
            {
                scr44_NewGroup(0, TYPE_WEAK, 5, 30);
            }
            else if (o44__Game.wave == 3)
            {
                scr44_NewGroup(0, TYPE_PTERO, 5, 60);
            }
            else if (o44__Game.wave == 4)
            {
                scr44_NewGroup(0, TYPE_MED, 6, 40);
            }
            else if (o44__Game.wave == 5)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 4, 100);
            }
            else if (o44__Game.wave == 6)
            {
                scr44_NewGroup(0, TYPE_PTERO, 10, 80);
            }
            else if (o44__Game.wave == 7)
            {
                scr44_NewGroup(0, TYPE_FAST, 10, 50);
            }
            else if (o44__Game.wave == 8)
            {
                scr44_NewGroup(0, TYPE_PTERO, 10, 80);
            }
            else if (o44__Game.wave == 9)
            {
                scr44_NewGroup(0, TYPE_PTERO, 15, 80);
                scr44_NewGroup(1, TYPE_ARMOR, 10, 40);
            }
            else if (o44__Game.wave == 10)
            {
                scr44_NewGroup(0, TYPE_PTERO, 15, 100);
                scr44_NewGroup(1, TYPE_FAST, 20, 40);
                scr44_NewGroup(2, TYPE_ARMOR, 10, 60);
            }
        }
    }
    else if (o44__Game.currLevel == 9)
    {
        if (o44__Game.wave == 1)
        {
            scr44_NewGroup(0, TYPE_WEAK, 10, 40);
        }
        else if (o44__Game.wave == 2)
        {
            scr44_NewGroup(0, TYPE_WEAK, 10, 30);
            scr44_NewGroup(1, TYPE_MED, 5, 40);
        }
        else if (o44__Game.wave == 3)
        {
            scr44_NewGroup(0, TYPE_WEAK, 10, 20);
            scr44_NewGroup(1, TYPE_FAST, 5, 20);
        }
        else if (o44__Game.wave == 4)
        {
            scr44_NewGroup(0, TYPE_WEAK, 15, 30);
            scr44_NewGroup(1, TYPE_MED, 10, 40);
            scr44_NewGroup(2, TYPE_FAST, 10, 20);
        }
        else if (o44__Game.wave == 5)
        {
            scr44_NewGroup(0, TYPE_WEAK, 15, 20);
            scr44_NewGroup(1, TYPE_MED, 10, 30);
            scr44_NewGroup(2, TYPE_ARMOR, 5, 60);
        }
        else if (o44__Game.wave == 6)
        {
            scr44_NewGroup(0, TYPE_MED, 10, 20);
            scr44_NewGroup(1, TYPE_ARMOR, 8, 50);
            scr44_NewGroup(2, TYPE_FAST, 15, 20);
        }
        else if (o44__Game.wave == 7)
        {
            scr44_NewGroup(0, TYPE_MED, 15, 30);
            scr44_NewGroup(1, TYPE_FAST, 20, 20);
            scr44_NewGroup(2, TYPE_SKEETER, 5, 40);
            scr44_NewGroup(3, TYPE_ARMOR, 10, 40);
        }
        else if (o44__Game.wave == 8)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 10, 30);
            scr44_NewGroup(1, TYPE_SKEETER, 5, 30);
            scr44_NewGroup(2, TYPE_FAST, 20, 10);
            scr44_NewGroup(3, TYPE_PTERO, 5, 60);
        }
        else if (o44__Game.wave == 9)
        {
            scr44_NewGroup(0, TYPE_WEAK, 100, 20);
        }
        else if (o44__Game.wave == 10)
        {
            scr44_NewGroup(0, TYPE_MAMMOTH, 1, 40);
            scr44_NewGroup(1, TYPE_ARMOR, 15, 40);
            scr44_NewGroup(2, TYPE_FAST, 30, 20);
        }
        else if (o44__Game.wave == 11)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 15, 30);
            scr44_NewGroup(1, TYPE_WEAK, 40, 20);
            scr44_NewGroup(2, TYPE_SKEETER, 10, 40);
            scr44_NewGroup(3, TYPE_PTERO, 10, 60);
        }
        else if (o44__Game.wave == 12)
        {
            scr44_NewGroup(0, TYPE_ARMOR, 15, 30);
            scr44_NewGroup(1, TYPE_MAMMOTH, 1, 40);
            scr44_NewGroup(2, TYPE_FAST, 30, 20);
            scr44_NewGroup(3, TYPE_PTERO, 10, 40);
        }
        else if (o44__Game.wave == 13)
        {
            scr44_NewGroup(0, TYPE_WEAK, 40, 20);
            scr44_NewGroup(1, TYPE_MED, 20, 30);
            scr44_NewGroup(2, TYPE_ARMOR, 20, 40);
            scr44_NewGroup(3, TYPE_FAST, 30, 10);
            scr44_NewGroup(4, TYPE_PTERO, 10, 30);
        }
        else if (o44__Game.wave == 14)
        {
            scr44_NewGroup(0, TYPE_MAMMOTH, 1, 40);
            scr44_NewGroup(1, TYPE_PTERO, 15, 40);
            scr44_NewGroup(2, TYPE_ARMOR, 20, 30);
            scr44_NewGroup(3, TYPE_MAMMOTH, 2, 60);
            scr44_NewGroup(4, TYPE_FAST, 40, 10);
        }
        else if (o44__Game.wave == 15)
        {
            scr44_NewGroup(0, TYPE_MAMMOTH, 1, 40);
            scr44_NewGroup(1, TYPE_ARMOR, 20, 30);
            scr44_NewGroup(2, TYPE_MAMMOTH, 2, 50);
            scr44_NewGroup(3, TYPE_FAST, 40, 10);
            scr44_NewGroup(4, TYPE_MAMMOTH, 3, 60);
            scr44_NewGroup(5, TYPE_PTERO, 15, 40);
        }
    }
    else if (o44__Game.currLevel == 10)
    {
        if (arg0 == 1)
        {
            if (o44__Game.wave == 1)
            {
                scr44_NewGroup(0, TYPE_WEAK, 3, 40);
            }
            else if (o44__Game.wave == 2)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 40);
            }
            else if (o44__Game.wave == 3)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 30);
            }
            else if (o44__Game.wave == 4)
            {
                scr44_NewGroup(0, TYPE_FAST, 10, 30);
            }
            else if (o44__Game.wave == 5)
            {
                scr44_NewGroup(0, TYPE_MED, 10, 40);
                scr44_NewGroup(1, TYPE_FAST, 10, 20);
            }
            else if (o44__Game.wave == 6)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 5, 60);
                scr44_NewGroup(1, TYPE_MED, 10, 30);
            }
            else if (o44__Game.wave == 7)
            {
                scr44_NewGroup(0, TYPE_FAST, 10, 20);
                scr44_NewGroup(1, TYPE_ARMOR, 10, 60);
            }
            else if (o44__Game.wave == 8)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 10, 40);
                scr44_NewGroup(1, TYPE_FAST, 15, 20);
            }
            else if (o44__Game.wave == 9)
            {
                scr44_NewGroup(0, TYPE_MED, 20, 40);
                scr44_NewGroup(1, TYPE_FAST, 20, 10);
                scr44_NewGroup(2, TYPE_ARMOR, 10, 30);
            }
            else if (o44__Game.wave == 10)
            {
                scr44_NewGroup(0, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(1, TYPE_ARMOR, 15, 50);
                scr44_NewGroup(2, TYPE_FAST, 20, 10);
            }
            else if (o44__Game.wave == 11)
            {
                scr44_NewGroup(0, TYPE_FAST, 25, 10);
                scr44_NewGroup(1, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(2, TYPE_MED, 20, 30);
            }
            else if (o44__Game.wave == 12)
            {
                scr44_NewGroup(0, TYPE_MED, 25, 40);
                scr44_NewGroup(1, TYPE_ARMOR, 15, 40);
                scr44_NewGroup(2, TYPE_MAMMOTH, 1, 20);
            }
            else if (o44__Game.wave == 13)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 20, 40);
                scr44_NewGroup(1, TYPE_MED, 25, 30);
                scr44_NewGroup(2, TYPE_FAST, 20, 10);
                scr44_NewGroup(3, TYPE_MAMMOTH, 1, 20);
            }
            else if (o44__Game.wave == 14)
            {
                scr44_NewGroup(0, TYPE_MAMMOTH, 1, 40);
                scr44_NewGroup(1, TYPE_PTERO, 5, 40);
                scr44_NewGroup(2, TYPE_MED, 30, 40);
                scr44_NewGroup(3, TYPE_ARMOR, 15, 40);
            }
            else if (o44__Game.wave == 15)
            {
                scr44_NewGroup(0, TYPE_FAST, 30, 20);
                scr44_NewGroup(1, TYPE_MED, 30, 30);
                scr44_NewGroup(2, TYPE_PTERO, 10, 50);
                scr44_NewGroup(3, TYPE_MAMMOTH, 2, 40);
            }
            else if (o44__Game.wave == 16)
            {
                scr44_NewGroup(0, TYPE_MED, 35, 40);
                scr44_NewGroup(1, TYPE_MAMMOTH, 2, 30);
                scr44_NewGroup(2, TYPE_ARMOR, 20, 40);
                scr44_NewGroup(3, TYPE_PTERO, 10, 40);
            }
            else if (o44__Game.wave == 17)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 20, 30);
                scr44_NewGroup(1, TYPE_MED, 35, 30);
                scr44_NewGroup(2, TYPE_MAMMOTH, 2, 30);
                scr44_NewGroup(3, TYPE_PTERO, 10, 30);
                scr44_NewGroup(4, TYPE_FAST, 30, 10);
            }
            else if (o44__Game.wave == 18)
            {
                scr44_NewGroup(0, TYPE_MAMMOTH, 2, 40);
                scr44_NewGroup(1, TYPE_FAST, 30, 10);
                scr44_NewGroup(2, TYPE_MAMMOTH, 1, 30);
                scr44_NewGroup(3, TYPE_MED, 40, 40);
                scr44_NewGroup(4, TYPE_PTERO, 10, 30);
            }
            else if (o44__Game.wave == 19)
            {
                scr44_NewGroup(0, TYPE_MAMMOTH, 2, 30);
                scr44_NewGroup(1, TYPE_MED, 40, 30);
                scr44_NewGroup(2, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(3, TYPE_PTERO, 15, 40);
                scr44_NewGroup(4, TYPE_MAMMOTH, 2, 30);
                scr44_NewGroup(5, TYPE_FAST, 30, 10);
            }
            else if (o44__Game.wave == 20)
            {
                scr44_NewGroup(0, TYPE_MED, 40, 40);
                scr44_NewGroup(1, TYPE_MAMMOTH, 3, 30);
                scr44_NewGroup(2, TYPE_MED, 40, 30);
                scr44_NewGroup(3, TYPE_FAST, 40, 20);
                scr44_NewGroup(4, TYPE_MED, 50, 40);
                scr44_NewGroup(5, TYPE_KING_TYRA, 1, 20);
            }
        }
        else if (arg0 == 2)
        {
            if (o44__Game.wave == 1)
            {
                scr44_NewGroup(0, TYPE_WEAK, 3, 40);
            }
            else if (o44__Game.wave == 2)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 40);
            }
            else if (o44__Game.wave == 3)
            {
                scr44_NewGroup(0, TYPE_FAST, 5, 20);
            }
            else if (o44__Game.wave == 4)
            {
                scr44_NewGroup(0, TYPE_FAST, 10, 30);
            }
            else if (o44__Game.wave == 5)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 5, 60);
                scr44_NewGroup(1, TYPE_MED, 10, 40);
            }
            else if (o44__Game.wave == 6)
            {
                scr44_NewGroup(0, TYPE_FAST, 10, 20);
                scr44_NewGroup(1, TYPE_ARMOR, 5, 40);
            }
            else if (o44__Game.wave == 7)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 10, 60);
                scr44_NewGroup(1, TYPE_FAST, 10, 20);
            }
            else if (o44__Game.wave == 8)
            {
                scr44_NewGroup(0, TYPE_FAST, 15, 20);
                scr44_NewGroup(1, TYPE_ARMOR, 10, 30);
            }
            else if (o44__Game.wave == 9)
            {
                scr44_NewGroup(0, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(1, TYPE_MED, 15, 30);
                scr44_NewGroup(2, TYPE_FAST, 15, 20);
            }
            else if (o44__Game.wave == 10)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 15, 60);
                scr44_NewGroup(1, TYPE_MAMMOTH, 1, 40);
                scr44_NewGroup(2, TYPE_FAST, 20, 20);
            }
            else if (o44__Game.wave == 11)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 15, 30);
                scr44_NewGroup(1, TYPE_FAST, 20, 10);
                scr44_NewGroup(2, TYPE_MAMMOTH, 1, 20);
            }
            else if (o44__Game.wave == 12)
            {
                scr44_NewGroup(0, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(1, TYPE_MED, 20, 30);
                scr44_NewGroup(2, TYPE_ARMOR, 20, 40);
            }
            else if (o44__Game.wave == 13)
            {
                scr44_NewGroup(0, TYPE_MED, 20, 30);
                scr44_NewGroup(1, TYPE_ARMOR, 15, 30);
                scr44_NewGroup(2, TYPE_FAST, 20, 20);
                scr44_NewGroup(3, TYPE_MAMMOTH, 2, 60);
            }
            else if (o44__Game.wave == 14)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 20, 40);
                scr44_NewGroup(1, TYPE_MED, 20, 30);
                scr44_NewGroup(2, TYPE_MAMMOTH, 2, 50);
                scr44_NewGroup(3, TYPE_FAST, 20, 10);
            }
            else if (o44__Game.wave == 15)
            {
                scr44_NewGroup(0, TYPE_MED, 30, 40);
                scr44_NewGroup(1, TYPE_MAMMOTH, 2, 40);
                scr44_NewGroup(2, TYPE_FAST, 20, 10);
                scr44_NewGroup(3, TYPE_ARMOR, 20, 30);
            }
            else if (o44__Game.wave == 16)
            {
                scr44_NewGroup(0, TYPE_MED, 30, 30);
                scr44_NewGroup(1, TYPE_ARMOR, 20, 30);
                scr44_NewGroup(2, TYPE_PTERO, 5, 50);
                scr44_NewGroup(3, TYPE_MAMMOTH, 2, 30);
            }
            else if (o44__Game.wave == 17)
            {
                scr44_NewGroup(0, TYPE_MED, 30, 30);
                scr44_NewGroup(1, TYPE_FAST, 30, 20);
                scr44_NewGroup(2, TYPE_ARMOR, 20, 40);
                scr44_NewGroup(3, TYPE_MAMMOTH, 3, 60);
                scr44_NewGroup(4, TYPE_PTERO, 5, 40);
            }
            else if (o44__Game.wave == 18)
            {
                scr44_NewGroup(0, TYPE_FAST, 30, 20);
                scr44_NewGroup(1, TYPE_PTERO, 10, 60);
                scr44_NewGroup(2, TYPE_MAMMOTH, 2, 40);
                scr44_NewGroup(3, TYPE_ARMOR, 20, 30);
                scr44_NewGroup(4, TYPE_MAMMOTH, 2, 40);
            }
            else if (o44__Game.wave == 19)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 20, 30);
                scr44_NewGroup(1, TYPE_MAMMOTH, 2, 40);
                scr44_NewGroup(2, TYPE_FAST, 30, 20);
                scr44_NewGroup(3, TYPE_MAMMOTH, 2, 40);
                scr44_NewGroup(4, TYPE_PTERO, 10, 40);
                scr44_NewGroup(5, TYPE_MAMMOTH, 2, 40);
            }
            else if (o44__Game.wave == 20)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 30, 40);
                scr44_NewGroup(1, TYPE_MAMMOTH, 4, 40);
                scr44_NewGroup(2, TYPE_ARMOR, 30, 30);
                scr44_NewGroup(3, TYPE_FAST, 40, 30);
                scr44_NewGroup(4, TYPE_ARMOR, 40, 40);
                scr44_NewGroup(5, TYPE_KING_STEG, 1, 20);
            }
        }
        else if (arg0 == 3)
        {
            if (o44__Game.wave == 1)
            {
                scr44_NewGroup(0, TYPE_WEAK, 3, 40);
            }
            else if (o44__Game.wave == 2)
            {
                scr44_NewGroup(0, TYPE_WEAK, 5, 30);
            }
            else if (o44__Game.wave == 3)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 30);
            }
            else if (o44__Game.wave == 4)
            {
                scr44_NewGroup(0, TYPE_MED, 10, 40);
            }
            else if (o44__Game.wave == 5)
            {
                scr44_NewGroup(0, TYPE_FAST, 10, 20);
            }
            else if (o44__Game.wave == 6)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 5, 60);
                scr44_NewGroup(1, TYPE_FAST, 10, 20);
            }
            else if (o44__Game.wave == 7)
            {
                scr44_NewGroup(0, TYPE_MED, 15, 40);
                scr44_NewGroup(1, TYPE_FAST, 10, 20);
            }
            else if (o44__Game.wave == 8)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 5, 40);
                scr44_NewGroup(1, TYPE_MED, 20, 40);
            }
            else if (o44__Game.wave == 9)
            {
                scr44_NewGroup(0, TYPE_MED, 20, 30);
                scr44_NewGroup(1, TYPE_ARMOR, 10, 30);
                scr44_NewGroup(2, TYPE_FAST, 20, 20);
            }
            else if (o44__Game.wave == 10)
            {
                scr44_NewGroup(0, TYPE_FAST, 20, 10);
                scr44_NewGroup(1, TYPE_MED, 20, 20);
                scr44_NewGroup(2, TYPE_ARMOR, 15, 60);
            }
            else if (o44__Game.wave == 11)
            {
                scr44_NewGroup(0, TYPE_MAMMOTH, 1, 40);
                scr44_NewGroup(1, TYPE_FAST, 20, 20);
                scr44_NewGroup(2, TYPE_MED, 30, 40);
            }
            else if (o44__Game.wave == 12)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 15, 30);
                scr44_NewGroup(1, TYPE_MAMMOTH, 1, 30);
                scr44_NewGroup(2, TYPE_FAST, 20, 10);
            }
            else if (o44__Game.wave == 13)
            {
                scr44_NewGroup(0, TYPE_MED, 30, 30);
                scr44_NewGroup(1, TYPE_ARMOR, 20, 50);
                scr44_NewGroup(2, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(3, TYPE_PTERO, 10, 60);
            }
            else if (o44__Game.wave == 14)
            {
                scr44_NewGroup(0, TYPE_MED, 30, 20);
                scr44_NewGroup(1, TYPE_MAMMOTH, 2, 50);
                scr44_NewGroup(2, TYPE_PTERO, 10, 40);
                scr44_NewGroup(3, TYPE_FAST, 30, 20);
            }
            else if (o44__Game.wave == 15)
            {
                scr44_NewGroup(0, TYPE_SKEETER, 10, 30);
                scr44_NewGroup(1, TYPE_PTERO, 15, 40);
                scr44_NewGroup(2, TYPE_MAMMOTH, 2, 40);
                scr44_NewGroup(3, TYPE_FAST, 30, 10);
            }
            else if (o44__Game.wave == 16)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 20, 40);
                scr44_NewGroup(1, TYPE_SKEETER, 15, 30);
                scr44_NewGroup(2, TYPE_PTERO, 15, 30);
                scr44_NewGroup(3, TYPE_MAMMOTH, 2, 30);
            }
            else if (o44__Game.wave == 17)
            {
                scr44_NewGroup(0, TYPE_MED, 30, 20);
                scr44_NewGroup(1, TYPE_MAMMOTH, 2, 20);
                scr44_NewGroup(2, TYPE_SKEETER, 20, 30);
                scr44_NewGroup(3, TYPE_PTERO, 20, 40);
                scr44_NewGroup(4, TYPE_FAST, 30, 10);
            }
            else if (o44__Game.wave == 18)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 20, 30);
                scr44_NewGroup(1, TYPE_SKEETER, 30, 30);
                scr44_NewGroup(2, TYPE_MAMMOTH, 3, 50);
                scr44_NewGroup(3, TYPE_FAST, 30, 10);
                scr44_NewGroup(4, TYPE_PTERO, 20, 30);
            }
            else if (o44__Game.wave == 19)
            {
                scr44_NewGroup(0, TYPE_PTERO, 20, 30);
                scr44_NewGroup(1, TYPE_MAMMOTH, 2, 40);
                scr44_NewGroup(2, TYPE_ARMOR, 20, 30);
                scr44_NewGroup(3, TYPE_FAST, 30, 10);
                scr44_NewGroup(4, TYPE_MAMMOTH, 2, 30);
                scr44_NewGroup(5, TYPE_PTERO, 20, 30);
            }
            else if (o44__Game.wave == 20)
            {
                scr44_NewGroup(0, TYPE_PTERO, 20, 40);
                scr44_NewGroup(1, TYPE_FAST, 40, 30);
                scr44_NewGroup(2, TYPE_PTERO, 20, 30);
                scr44_NewGroup(3, TYPE_MAMMOTH, 2, 20);
                scr44_NewGroup(4, TYPE_PTERO, 30, 40);
                scr44_NewGroup(5, TYPE_KING_PTERO, 1, 20);
            }
        }
        else if (arg0 == 4)
        {
            if (o44__Game.wave == 1)
            {
                scr44_NewGroup(0, TYPE_WEAK, 3, 40);
            }
            else if (o44__Game.wave == 2)
            {
                scr44_NewGroup(0, TYPE_WEAK, 5, 30);
            }
            else if (o44__Game.wave == 3)
            {
                scr44_NewGroup(0, TYPE_WEAK, 10, 40);
            }
            else if (o44__Game.wave == 4)
            {
                scr44_NewGroup(0, TYPE_MED, 5, 40);
            }
            else if (o44__Game.wave == 5)
            {
                scr44_NewGroup(0, TYPE_FAST, 10, 30);
            }
            else if (o44__Game.wave == 6)
            {
                scr44_NewGroup(0, TYPE_FAST, 10, 20);
            }
            else if (o44__Game.wave == 7)
            {
                scr44_NewGroup(0, TYPE_WEAK, 20, 40);
                scr44_NewGroup(1, TYPE_FAST, 10, 20);
            }
            else if (o44__Game.wave == 8)
            {
                scr44_NewGroup(0, TYPE_MED, 10, 30);
                scr44_NewGroup(1, TYPE_ARMOR, 5, 60);
            }
            else if (o44__Game.wave == 9)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 5, 30);
                scr44_NewGroup(1, TYPE_WEAK, 30, 40);
                scr44_NewGroup(2, TYPE_FAST, 15, 20);
            }
            else if (o44__Game.wave == 10)
            {
                scr44_NewGroup(0, TYPE_MED, 15, 30);
                scr44_NewGroup(1, TYPE_ARMOR, 10, 40);
                scr44_NewGroup(2, TYPE_FAST, 20, 20);
            }
            else if (o44__Game.wave == 11)
            {
                scr44_NewGroup(0, TYPE_WEAK, 40, 40);
                scr44_NewGroup(1, TYPE_FAST, 20, 10);
                scr44_NewGroup(2, TYPE_ARMOR, 10, 40);
            }
            else if (o44__Game.wave == 12)
            {
                scr44_NewGroup(0, TYPE_MAMMOTH, 1, 40);
                scr44_NewGroup(1, TYPE_ARMOR, 10, 30);
                scr44_NewGroup(2, TYPE_FAST, 25, 20);
            }
            else if (o44__Game.wave == 13)
            {
                scr44_NewGroup(0, TYPE_MED, 20, 40);
                scr44_NewGroup(1, TYPE_MAMMOTH, 1, 30);
                scr44_NewGroup(2, TYPE_FAST, 30, 30);
                scr44_NewGroup(3, TYPE_ARMOR, 15, 40);
            }
            else if (o44__Game.wave == 14)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 15, 30);
                scr44_NewGroup(1, TYPE_WEAK, 40, 30);
                scr44_NewGroup(2, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(3, TYPE_FAST, 30, 20);
            }
            else if (o44__Game.wave == 15)
            {
                scr44_NewGroup(0, TYPE_FAST, 30, 10);
                scr44_NewGroup(1, TYPE_ARMOR, 20, 40);
                scr44_NewGroup(2, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(3, TYPE_PTERO, 5, 50);
            }
            else if (o44__Game.wave == 16)
            {
                scr44_NewGroup(0, TYPE_MED, 20, 30);
                scr44_NewGroup(1, TYPE_MAMMOTH, 2, 40);
                scr44_NewGroup(2, TYPE_PTERO, 5, 40);
                scr44_NewGroup(3, TYPE_FAST, 30, 10);
            }
            else if (o44__Game.wave == 17)
            {
                scr44_NewGroup(0, TYPE_WEAK, 40, 20);
                scr44_NewGroup(1, TYPE_FAST, 30, 10);
                scr44_NewGroup(2, TYPE_PTERO, 10, 50);
                scr44_NewGroup(3, TYPE_MAMMOTH, 2, 30);
                scr44_NewGroup(4, TYPE_ARMOR, 20, 30);
            }
            else if (o44__Game.wave == 18)
            {
                scr44_NewGroup(0, TYPE_ARMOR, 20, 30);
                scr44_NewGroup(1, TYPE_MED, 30, 40);
                scr44_NewGroup(2, TYPE_MAMMOTH, 2, 20);
                scr44_NewGroup(3, TYPE_PTERO, 10, 40);
                scr44_NewGroup(4, TYPE_FAST, 30, 10);
            }
            else if (o44__Game.wave == 19)
            {
                scr44_NewGroup(0, TYPE_MAMMOTH, 1, 20);
                scr44_NewGroup(1, TYPE_WEAK, 50, 40);
                scr44_NewGroup(2, TYPE_PTERO, 10, 30);
                scr44_NewGroup(3, TYPE_ARMOR, 20, 30);
                scr44_NewGroup(4, TYPE_FAST, 30, 10);
                scr44_NewGroup(5, TYPE_MAMMOTH, 2, 20);
            }
            else if (o44__Game.wave == 20)
            {
                scr44_NewGroup(0, TYPE_WEAK, 50, 40);
                scr44_NewGroup(1, TYPE_FAST, 40, 30);
                scr44_NewGroup(2, TYPE_WEAK, 60, 40);
                scr44_NewGroup(3, TYPE_MAMMOTH, 1, 10);
                scr44_NewGroup(4, TYPE_WEAK, 60, 30);
                scr44_NewGroup(5, TYPE_KING_RAP, 1, 20);
            }
        }
    }
    
    o44__Game.groupsTotal += numGroups;
    alarm[0] = -1;
}
