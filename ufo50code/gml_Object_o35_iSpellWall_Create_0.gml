ox = 0;
oy = 0;
si = -1;
sirange = 3;
visRangeMax = 3;
visRangeMin = 1;
isWall = true;
canMove = false;
used = false;
mySpellId = -1;
mySpellName = "NONE";
inputInstruct[0] = 0;
interactName[0] = scrString("env_spell_wall_prompt");
interactRange = 1;

scrGetRandomState = function()
{
    return [random_get_seed(), global.rng_state_1, global.rng_state_2];
};
