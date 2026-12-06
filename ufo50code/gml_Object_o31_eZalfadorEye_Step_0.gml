if (life < lifep)
{
    if (instance_exists(dad))
        dad.life -= lifep - life;
    
    lifep = life;
}
