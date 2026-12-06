exit;

for (j = 0; j < 12; j++)
{
    for (i = 0; i < 16; i++)
        mapUndo[i + j] = mapUndoTemp[i + j];
}
