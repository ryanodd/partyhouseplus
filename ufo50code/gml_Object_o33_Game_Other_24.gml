scr33_LoadAI(difficulty);
var enemy;

if (player == 1)
    enemy = 2;
else
    enemy = 1;

var enemyXTotal = 0;
var enemyYTotal = 0;
var enemyTotal = 0;
var enemyPoisoned = 0;

with (o33__Unit)
{
    if (player == enemy)
    {
        enemyXTotal += pX;
        enemyYTotal += pY;
        enemyTotal++;
        
        if (poisoned)
            enemyPoisoned++;
    }
}

enemyCenterX = enemyXTotal / enemyTotal;
enemyCenterY = enemyYTotal / enemyTotal;
var currLeadership = leadership[player];

if (mode == MODE_WAR && inCastle == player)
    currLeadership++;

utility = false;
var availUnits = min(ds_list_size(battleList[player]), leadership[player]);

for (var i = 0; i < availUnits; i++)
{
    var unit = ds_list_find_value(battleList[player], i);
    
    if (instance_exists(unit))
    {
        utility[i] = 1000;
        var dEnemy = true_round(point_distance(unit.pX, unit.pY, enemyCenterX, enemyCenterY));
        utility[i] -= dEnemy;
        
        if (unit.projCost > 0 && crystals[player] == 0)
            utility[i] -= 500;
        
        if (unit.stunned)
            utility[i] -= 250;
        
        if (unit.projCost > 0 && crystals[player] > 2)
            utility[i] += 100;
        
        if (unit.type == UnknownEnum.Value_6 && enemyPoisoned == enemyTotal)
            utility[i] -= 500;
        
        if (utility[i] < 1)
            utility[i] = 1;
    }
}

var choice = 0;
var bestUtility = -999999;

for (var i = 0; i < availUnits; i++)
{
    if (utility[i] > bestUtility)
    {
        choice = i;
        bestUtility = utility[i];
    }
}

if (scrIRandomRange(1, 100) <= aiRandomPickChance)
    choice = scrIRandomRange(0, availUnits - 1);

uIndex[player] = choice;
currUnit = ds_list_find_value(battleList[player], uIndex[player]);

enum UnknownEnum
{
    Value_6 = 6
}
