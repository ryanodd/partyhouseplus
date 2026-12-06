event_inherited();
lifeMax = 200;
life = lifeMax;
dropRate = 0;
stunnable = false;
bossType = true;
var _bossName = "";

with (o31_Mas)
    _bossName = bossTextSlorp;

bossName = _bossName;
rPre = -1;
xc = x;
xcc = x;
yc = y;
tBody = 0;
iBody = 0;
iMouth = 0;
xOff = 0;

for (var i = 0; i < 2; i++)
{
    var j = (2 * i) - 1;
    hand[i] = instance_create(x + (64 * j), y, o31_eSlorpHand);
    hand[i].face = j;
    hand[i].ysine = scrWrap(180 + (90 * j), 360);
    hand[i].dad = id;
    
    with (hand[i])
    {
        xPos[0] = x;
        yPos[0] = y;
        xPos[1] = x + (8 * face);
        yPos[1] = y - 24;
        xPos[2] = x - (8 * face);
        yPos[2] = y + 8;
        xPos[3] = x + (16 * face);
        yPos[3] = y - 48;
    }
}

hand[0].oHand = hand[1];
hand[1].oHand = hand[0];

for (var i = 0; i < 2; i++)
{
    for (var j = 0; j < 3; j++)
    {
        xOrb[i][j] = x;
        yOrb[i][j] = y;
    }
}
