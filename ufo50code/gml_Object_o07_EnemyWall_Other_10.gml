var _q = ds_queue_create();
var _l = ds_list_create();

with (o07_EnemyWall)
{
    if (abs(x - other.x) <= 16 && abs(y - other.y) <= 16)
    {
        ds_queue_enqueue(_q, id);
        ds_list_add(_l, id);
    }
}

while (ds_queue_size(_q) > 0)
{
    var _dq = ds_queue_dequeue(_q);
    
    with (_dq)
    {
        active = true;
        
        with (o07_EnemyWall)
        {
            if (ds_list_find_index(_l, id) == -1)
            {
                if (abs(x - other.x) <= 16 && abs(y - other.y) <= 16)
                {
                    ds_queue_enqueue(_q, id);
                    ds_list_add(_l, id);
                }
            }
        }
    }
}

ds_queue_destroy(_q);
ds_list_destroy(_l);
