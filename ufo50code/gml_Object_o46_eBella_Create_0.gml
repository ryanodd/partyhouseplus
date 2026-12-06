event_inherited();
photoType = 5;
lifeMax = 160;

if (global.numPlayers == 2)
    lifeMax = floor(lifeMax * 1.5);

life = lifeMax;
worth = 0;
mSpeed = 2;
photoImg = 1;
xx = x;
yy = y;
tPos = 0;
xPos = 0;
yPos = 0;
xPosD = 0;
yPosD = 0;
stepAtt = 0;
tAtt = 0;
ySine = 0;
sine = 90;
yDif = 0;
shotSound = false;
yEscape = 0;
dsBul = ds_list_create();

for (var i = 0; i < 8; i++)
    ds_list_add(dsBul, -28 + (8 * i));

scrShuffle(dsBul);
