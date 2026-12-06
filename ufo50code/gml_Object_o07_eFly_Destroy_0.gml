event_inherited();

if (hp <= 0)
{
    with (o07__Enemy)
    {
        if (distance_to_object(other.id) < 10)
            hp -= 5;
    }
}
