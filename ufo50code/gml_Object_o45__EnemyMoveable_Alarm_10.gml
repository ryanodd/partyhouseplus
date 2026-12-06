if (room == rm45_CyberOwls && !instance_exists(o45_aForkliftKey) && instance_exists(o45__Game) && o45__Game.currLevel == 0 && camera_get_view_x(view_get_camera(0)) >= 1888)
{
    var _dropKey = true;
    
    with (o45__EnemyMoveable)
    {
        if (id != other.id && scrOnScreenEx(0))
        {
            _dropKey = false;
            break;
        }
    }
    
    if (_dropKey)
    {
        with (o45__EnemyMoveable)
            instance_destroy();
        
        instance_create(x - 8, y - 8, o45_aForkliftKey);
    }
}

instance_destroy();
