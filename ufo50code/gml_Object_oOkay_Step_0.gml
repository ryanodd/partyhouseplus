if (okay)
{
    instance_destroy();
    exit;
}

if (!delayInput)
    scrGetInputMerged();
else
    delayInput = false;

if (fire2pressed || keyboard_check_pressed(vk_enter))
    okay = true;

x = camera_get_view_x(view_get_camera(0)) + 192;
y = camera_get_view_y(view_get_camera(0)) + 108;
