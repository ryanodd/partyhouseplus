if (overlapInvincible)
    overlapInvincible = false;

if (stunCount == 0)
{
    if (sprite_index != s27_EnemyLook)
        sprite_index = s27_Enemy;
}

if (o27_Player.eaterCount > 0)
    sprite_index = s27_eScared;

depth = room_height - y - 1;
