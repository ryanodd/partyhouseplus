function scr12_SkillHas(arg0, arg1)
{
    for (i = 0; i < 10; i++)
    {
        if (o12__Game.party[arg1].skills[i] == arg0)
            return true;
    }
    
    return false;
}
