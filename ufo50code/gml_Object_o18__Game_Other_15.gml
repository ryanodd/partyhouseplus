undoPointExists = false;
ds_list_clear(undoList);
undoPointIndex = -1;
drawUndoMsgCount = 0;

for (var j = 0; j < 12; j++)
{
    for (var i = 0; i < 16; i++)
        mapUndoTemp[i + (j * 16)] = 5;
}
