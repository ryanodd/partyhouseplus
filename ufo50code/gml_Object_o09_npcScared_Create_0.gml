event_inherited();
type = ENEMY_SCARED;
item = 0;
hpStart = 1;
hp = hpStart;
state = ESTATE_WALK_IN_FROM_OFFSCREEN;
faceLeft = true;
countsAsKill = false;
n = rand(1, 6);

if (n == 1)
    sprite_index = s09_npcScared1;
else if (n == 2)
    sprite_index = s09_npcScared2;
else if (n == 3)
    sprite_index = s09_npcScared3;
else if (n == 4)
    sprite_index = s09_npcScared4;
else if (n == 5)
    sprite_index = s09_npcScared5;
else
    sprite_index = s09_npcScared6;
