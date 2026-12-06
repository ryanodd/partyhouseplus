if (other.damage < 0 || o45__Game.hp <= 0)
    exit;

if (other.object_index == o45_eSniperBG)
    exit;

if (other.object_index == o45_eJetpacker)
    exit;

with (other.id)
{
    if (place_meeting(x, y, o45__PlayerHit))
        exit;
}

if ((invincibility == 0 && !other.stunned) && !place_meeting(x, y, o45__PlayerHit))
{
    damageFor = other.damage;
    event_user(15);
}
