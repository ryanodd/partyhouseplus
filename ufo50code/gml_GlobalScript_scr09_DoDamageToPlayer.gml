function scr09_DoDamageToPlayer()
{
    var _player = argument[0];
    var _baseDamage = argument[1];
    var _passive = false;
    
    if (argument_count > 2)
        _passive = argument[2];
    
    with (_player)
    {
        hp -= max(1, _baseDamage - ceil(myTough * 2));
        hp = max(0, hp);
        
        if (!_passive)
            event_user(0);
    }
}
