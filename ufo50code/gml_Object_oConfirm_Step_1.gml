if (!delayInput)
    scrGetInputMerged();
else
    delayInput = false;

if (choice != -1 || fire1pressed)
{
    instance_destroy();
    exit;
}

if (pressLeft || pressRight || keyboard_check_pressed(vk_left) || keyboard_check_pressed(vk_right))
    sel = !sel;

if (fire2pressed || keyboard_check_pressed(vk_enter))
    choice = !sel;

x = camera_get_view_x(view_get_camera(0)) + 192;
y = camera_get_view_y(view_get_camera(0)) + 108;
