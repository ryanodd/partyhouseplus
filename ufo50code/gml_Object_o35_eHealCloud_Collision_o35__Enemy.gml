if (other.id != owner && other.hp > 0)
{
    if (other.stunCount == 0)
    {
        other.hp = min(other.hp + 2, other.hpMax);
        other.stunCount = 5;
    }
}
