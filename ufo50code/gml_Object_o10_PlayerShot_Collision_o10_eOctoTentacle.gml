if (shotSpeed <= 0)
    exit;

with (other.id)
    hp -= other.damage;

event_user(0);
