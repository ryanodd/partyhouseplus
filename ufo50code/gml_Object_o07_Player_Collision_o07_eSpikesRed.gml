if (other.active && (position_meeting(x, y - 6, other.id) || position_meeting(x, y + 6, other.id)))
    scr07_PlayerHurt(other.id, other.damage);
