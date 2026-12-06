ox = 0;
oy = 0;
si = 0;
sirange = 0;
visRangeMax = 0;
visRangeMin = 0;
isWall = true;
canMove = false;
used = false;
interactRange = 1;

switch (o35_Game.currentEnviron)
{
    case 0:
        interactName[0] = scrString("env_torch_prompt1");
        break;
    
    case 1:
        interactName[0] = scrString("env_fungus_prompt1");
        break;
    
    case 2:
        interactName[0] = scrString("env_hole_prompt1");
        break;
}
