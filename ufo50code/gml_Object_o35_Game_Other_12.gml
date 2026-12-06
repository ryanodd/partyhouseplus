with (o35_Game)
    scrSfx(soundUIMenuOpen, 20);

var _interactable = 0;
var _inSetpiece = false;
var _itemCount = 0;
var _itemObj = -4;
ds_list_clear(interactList);
interactSelect = 0;

with (o35_iSetpiece)
{
    if (ox == other.pX && oy == other.pY)
        _inSetpiece = true;
}

ds_list_add(interactList, -2);

with (o35__Interactable)
{
    if (ox == other.pX && oy == other.pY)
    {
        if (object_index == o35_DroppedItem)
        {
            _itemObj = id;
            
            if (itemIs == UnknownEnum.Value_40)
                _itemObj.interactName[0] = scrStringFormat(scrString("item_take_gems"), itemCount);
            
            if (itemIs == UnknownEnum.Value_39)
                _itemObj.interactName[0] = scrStringFormat(scrString("item_take_keys"), itemCount);
            
            for (var _z = 0; _z < array_length(interactName); _z++)
            {
                ds_list_add(other.interactList, id);
                _interactable++;
            }
        }
        else if (is_array(interactName))
        {
            for (var _z = 0; _z < array_length(interactName); _z++)
            {
                ds_list_add(other.interactList, id);
                _interactable++;
            }
        }
    }
    else if (((abs(ox - other.pX) <= interactRange && oy == other.pY) || (abs(oy - other.pY) <= interactRange && ox == other.pX)) && other.pDir == point_direction(other.pX, other.pY, ox, oy) && is_array(interactName))
    {
        for (var _z = 0; _z < array_length(interactName); _z++)
        {
            ds_list_add(other.interactList, id);
            _interactable++;
        }
    }
}

if (!_inSetpiece)
    ds_list_add(interactList, -1);

gameState = UnknownEnum.Value_3;

enum UnknownEnum
{
    Value_3 = 3,
    Value_39 = 39,
    Value_40
}
