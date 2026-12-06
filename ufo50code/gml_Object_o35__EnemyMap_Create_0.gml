depth = 60;
mx = 0;
my = 0;
si = 0;
sirange = 2;
visRangeMax = 3;
visRangeMin = 1;
seen = false;
immobile = false;
mobDifficulty = clamp(scrChoose(0, 0, 0, 1, 1) + sign((o35_Game.turnCount div 100) - 1), 0, 2);
mobMove = 2;
mobType = scrChoose(0, 0, 0, 1);

if (mobType == 1)
    mobMove = 0;

moveDir = 0;
mobAge = 0;

if (mobType == 1)
    si = 11;

if (mobType == 5)
    si = 41;

mobCreatures = [[0], [0]];
mobCreatures = [[0], [0]];
doDestroy = true;
isShielded = 0;
isPoisoned = 0;
isHasted = 0;
isBurning = 0;
isStone = 0;
isFrozen = 0;
isSilenced = 0;
mapStunned = 0;
firstStrike = 0;
itemDrop = -1;
essenceDrop = o35_Game.currentFloor > 0;
damageTaken = 0;
event_user(0);
event_user(1);
