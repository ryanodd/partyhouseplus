var f = ds_list_create();
ds_list_clear(dropletListX);
ds_list_clear(dropletListY);
ds_list_clear(dropletChosen);

for (var i = 0; i < (image_xscale * image_yscale); i++)
{
    var _x = i % image_xscale;
    var _y = i div image_xscale;
    var _xx = x + (_x * 16) + 8;
    var _yy = y + (_y * 16) + 8;
    
    if (position_meeting(_xx, _yy, o06__Wall))
        continue;
    
    if (position_meeting(_xx, _yy, o06__Slope))
        continue;
    
    if (position_meeting(_xx, _yy, o06_Pit))
        continue;
    
    if (position_meeting(_xx, _yy, o06_Water))
        continue;
    
    if (position_meeting(_xx, _yy, o06_WaterDroplet))
        continue;
    
    ds_list_set(dropletListX, ds_list_size(dropletListX), _x);
    ds_list_set(dropletListY, ds_list_size(dropletListY), _y);
    ds_list_set(f, ds_list_size(f), ds_list_size(f));
}

scrShuffle(f);

for (var i = 0; i < min(dropletCount + 1, ds_list_size(f) - 1); i++)
    ds_list_set(dropletChosen, i, ds_list_find_value(f, i));

ds_list_destroy(f);
