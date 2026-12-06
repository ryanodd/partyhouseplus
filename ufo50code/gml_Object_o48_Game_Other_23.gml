for (var t = 0; t <= NUM_THEMES; t++)
{
    themeTypes[t] = instance_create(0, 0, o48_Struct);
    themeTypes[t].index = t;
}

for (var t = 0; t < NUM_THEMES; t++)
{
    var walls = scrIRandomRange(0, NUM_WALLS - 1);
    
    do
    {
        walls = scr48_PlusWrap(walls, NUM_WALLS - 1);
        redundant = false;
        i = t - 1;
        
        while (i >= 0)
        {
            if (themeTypes[i].walls == walls)
                redundant = true;
            
            i--;
        }
    }
    until (!redundant);
    
    themeTypes[t].walls = walls;
    var floors = scrIRandomRange(0, NUM_FLOORS - 1);
    
    do
    {
        floors = scr48_PlusWrap(floors, NUM_FLOORS - 1);
        redundant = false;
        i = t - 1;
        
        while (i >= 0)
        {
            if (themeTypes[i].floors == floors)
                redundant = true;
            
            i--;
        }
    }
    until (!redundant);
    
    themeTypes[t].floors = floors;
}

for (i = 0; i <= ATOM_COLS; i++)
{
    for (j = 0; j <= ATOM_ROWS; j++)
        theme[i][j] = themeTypes[0];
}

var i = scrIRandomRange(OVERWORLD_START_COL + 1, OVERWORLD_END_COL - 1);
var j = scrIRandomRange(OVERWORLD_START_ROW + 1, OVERWORLD_END_ROW - 1);

repeat (17)
{
    theme[i][j] = themeTypes[1];
    var dir = scrChoose(0, 90, 180, 270);
    i += dcos(dir);
    j -= dsin(dir);
    i = round(i);
    j = round(j);
    
    if (i < OVERWORLD_START_COL)
        i = OVERWORLD_START_COL;
    
    if (i > OVERWORLD_END_COL)
        i = OVERWORLD_END_COL;
    
    if (j < OVERWORLD_START_ROW)
        j = OVERWORLD_START_ROW;
    
    if (j > OVERWORLD_END_ROW)
        j = OVERWORLD_END_ROW;
}

var reps = 0;

do
{
    i = scrIRandomRange(OVERWORLD_START_COL + 1, OVERWORLD_END_COL - 1);
    j = scrIRandomRange(OVERWORLD_START_ROW + 1, OVERWORLD_END_ROW - 1);
    reps++;
    
    if (reps >= 999)
    {
        futureState = STATE_GAME_OVER;
        exit;
    }
}
until (theme[i][j] != themeTypes[1]);

repeat (14)
{
    theme[i][j] = themeTypes[2];
    var dir = scrChoose(0, 90, 180, 270);
    i += dcos(dir);
    j -= dsin(dir);
    i = round(i);
    j = round(j);
    
    if (i < OVERWORLD_START_COL)
        i = OVERWORLD_START_COL;
    
    if (i > OVERWORLD_END_COL)
        i = OVERWORLD_END_COL;
    
    if (j < OVERWORLD_START_ROW)
        j = OVERWORLD_START_ROW;
    
    if (j > OVERWORLD_END_ROW)
        j = OVERWORLD_END_ROW;
}

i = OVERWORLD_START_COL - 1;

while (i <= (OVERWORLD_END_COL + 1))
{
    j = OVERWORLD_START_ROW - 1;
    
    while (j <= (OVERWORLD_END_ROW + 1))
    {
        if (verify(atoms[i][j]) && atoms[i][j].jutOut)
        {
            if (atoms[i][j].jutDirection == GATE_EAST)
                theme[i][j] = theme[i - 1][j];
            
            if (atoms[i][j].jutDirection == GATE_WEST)
                theme[i][j] = theme[i + 1][j];
            
            if (atoms[i][j].jutDirection == GATE_NORTH)
                theme[i][j] = theme[i][j + 1];
            
            if (atoms[i][j].jutDirection == GATE_SOUTH)
                theme[i][j] = theme[i][j - 1];
        }
        
        j++;
    }
    
    i++;
}

themeTypes[DUNGEON_THEME].walls = DUNGEON_WALL_THEME;
themeTypes[DUNGEON_THEME].floors = DUNGEON_FLOOR_THEME;

for (j = DUNGEON_START_ROW; j <= DUNGEON_END_ROW; j++)
    theme[DUNGEON_START_COL][j] = themeTypes[DUNGEON_THEME];
