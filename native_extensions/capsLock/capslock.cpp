#include <windows.h>

extern "C" __declspec(dllexport) double caps_lock_ativo()
{
    SHORT estado = GetKeyState(VK_CAPITAL);

    return (estado & 1) ? 1.0 : 0.0;
}