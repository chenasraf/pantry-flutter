#include <glib.h>

#include "my_application.h"

// Flutter's GTK embedder presents stale frames on native Wayland with the
// proprietary NVIDIA driver: the app keeps rendering, but the window only
// repaints when something else forces it (flutter/flutter#195821). Running
// through XWayland avoids the broken path. A GDK_BACKEND the user set is left
// alone, so GDK_BACKEND=wayland still opts back in.
static void prefer_x11_on_nvidia_wayland() {
  if (g_getenv("GDK_BACKEND") != nullptr) return;
  if (g_getenv("WAYLAND_DISPLAY") == nullptr) return;
  if (g_getenv("DISPLAY") == nullptr) return;
  if (!g_file_test("/proc/driver/nvidia/version", G_FILE_TEST_EXISTS)) return;
  g_setenv("GDK_BACKEND", "x11", TRUE);
}

int main(int argc, char** argv) {
  prefer_x11_on_nvidia_wayland();
  g_autoptr(MyApplication) app = my_application_new();
  return g_application_run(G_APPLICATION(app), argc, argv);
}
