exit;
lvl++;

if (lvl > highestLevel)
    highestLevel = lvl;

selX++;
scrSaveGame(0);
scr13_ClearLevel();
subState = 0;
futureState = STATE_LEVEL_SELECT;
