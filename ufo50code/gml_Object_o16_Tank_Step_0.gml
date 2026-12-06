var _teeth = instance_place(x, y, o16_Scavenger);

if (instance_exists(_teeth))
    global.solutionState = true;
else
    global.solutionState = false;

if (instance_place(x, y, oEnemy) || instance_place(x, y, oHarm))
    scr16_pDamage();
