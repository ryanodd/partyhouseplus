for (var n = 0; n < 15; n += 1)
{
    if (floor(o06__Game.parbot[n]) == (x + (y * 10000000)))
    {
        instance_destroy();
        break;
    }
    else if (floor(o06__Game.parbot[n]) == 0)
    {
        data[0] = o06__Game.parBotData[n][0];
        data[1] = o06__Game.parBotData[n][1];
        data[2] = o06__Game.parBotData[n][2];
        break;
    }
}

myActivator = instance_place(x, y, o06_ParBotActivate);
