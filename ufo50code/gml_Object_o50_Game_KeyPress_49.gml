exit;
fogOfWar = !fogOfWar;

if (fogOfWar)
{
    for (var i = 0; i < GRID_X_NUM; i++)
    {
        for (var j = 0; j < GRID_Y_NUM; j++)
            map[i][j].revealed = false;
    }
}
