exit;

if (!ds_stack_empty(undoList))
{
    var _state;
    
    if (ds_stack_size(undoList) > 1)
        _state = ds_stack_pop(undoList);
    else
        _state = ds_stack_top(undoList);
    
    scr04_LoadGameState(_state);
    _state = undefined;
}
