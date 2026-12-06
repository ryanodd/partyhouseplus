active = false;
init = false;
dir = 0;
num = 1;
tBlink = 0;
TYPE_KING_TYRA = 0;
TYPE_KING_RAP = 1;
TYPE_KING_STEG = 2;
TYPE_KING_PTERO = 3;
TYPE_MAMMOTH = 4;
TYPE_WEAK = 5;
TYPE_MED = 6;
TYPE_FAST = 7;
TYPE_ARMOR = 8;
TYPE_PTERO = 9;
TYPE_SKEETER = 10;
TYPE_STEGO = 99;
numGroups = 0;
group = 0;
mons = 0;
waveDone = false;

for (var i = 0; i < 10; i++)
{
    groupType[i] = TYPE_WEAK;
    groupNum[i] = 8;
    groupTimer[i] = 20;
}
