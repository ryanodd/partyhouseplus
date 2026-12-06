if (!hitSomeone)
{
    var target = instance_position(x + 16, y + 16, o02___Unit);
    
    if (verify(target))
    {
        target.hp -= damage;
        target.hurt = 32;
        hitSomeone = true;
    }
}
