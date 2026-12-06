function scr47SpawnPatternRand(arg0, arg1, arg2, arg3, arg4, arg5)
{
    var ventype = arg0;
    var vpos1 = arg1;
    var vpos2 = arg2;
    var vint = arg3;
    var vnum = arg4;
    var vintlast = arg5;
    
    for (var i = 0; i < vnum; i++)
    {
        spawnNum++;
        esEnemyType[currlevel][spawnNum] = ventype;
        esPosition[currlevel][spawnNum] = vpos1 + ((vpos2 - vpos1) / 2) + ((sin((spawnNum + i) * 4) * (vpos2 - vpos1)) / 2);
        esInterval[currlevel][spawnNum] = vint;
    }
    
    esInterval[currlevel][spawnNum] = vintlast;
}
