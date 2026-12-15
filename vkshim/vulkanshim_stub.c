// Minimal x86-64 stand-in for the port's arm64-only libvulkanshim.so.
//
// The managed side P/Invokes "vulkanshim" for two things:
//   1. the Vulkan entry points         (vkCreateInstance, vkEnumerateInstance*, vkGetInstanceProcAddr)
//   2. a handful of diagnostics        (vkshimSuccessfulPresents, vkshimCompatibilitySummary, ...)
//
// Only the first group does real work: it forwards to the system loader (Mesa lavapipe in CI) via
// dlopen/dlsym. The second group returns neutral values - they exist so the P/Invokes resolve; nothing
// in the render path depends on them.
//
// Signatures for the vkshim* functions are taken from the decompiled call sites:
//   RwHost/Native.cs                       ulong vkshimSuccessfulPresents()
//   RwHost/AndroidMemoryAndGcGovernor.cs   void  vkshimRequestMaintenance()
//   RwHost/ExynosVulkanCompatBridge.cs     void  vkshimSetCacheDirectory(const char*)
//                                          char* vkshimCompatibilitySummary()
//   RwHost/VulkanLifecycleAndSwapchainGuard.cs int vkshimDeviceLost()
//                                              int vkshimTrimIdleCommandPool(void*, uint64)

#define VK_USE_PLATFORM_XLIB_KHR 0
#include <vulkan/vulkan.h>
#include <dlfcn.h>
#include <stdint.h>
#include <string.h>
#include <stdio.h>

static void *g_loader;
static PFN_vkGetInstanceProcAddr p_vkGetInstanceProcAddr;
static PFN_vkCreateInstance p_vkCreateInstance;
static PFN_vkEnumerateInstanceExtensionProperties p_vkEnumerateInstanceExtensionProperties;
static PFN_vkEnumerateInstanceLayerProperties p_vkEnumerateInstanceLayerProperties;
static PFN_vkEnumerateInstanceVersion p_vkEnumerateInstanceVersion;

static void load(void)
{
    if (g_loader) return;
    const char *names[] = { "libvulkan.so.1", "libvulkan.so", NULL };
    for (int i = 0; names[i]; i++)
    {
        g_loader = dlopen(names[i], RTLD_NOW | RTLD_GLOBAL);
        if (g_loader) break;
    }
    if (!g_loader)
    {
        fprintf(stderr, "[vkshim] cannot dlopen libvulkan: %s\n", dlerror());
        return;
    }
    p_vkGetInstanceProcAddr = (PFN_vkGetInstanceProcAddr)dlsym(g_loader, "vkGetInstanceProcAddr");
    p_vkCreateInstance = (PFN_vkCreateInstance)dlsym(g_loader, "vkCreateInstance");
    p_vkEnumerateInstanceExtensionProperties =
        (PFN_vkEnumerateInstanceExtensionProperties)dlsym(g_loader, "vkEnumerateInstanceExtensionProperties");
    p_vkEnumerateInstanceLayerProperties =
        (PFN_vkEnumerateInstanceLayerProperties)dlsym(g_loader, "vkEnumerateInstanceLayerProperties");
    p_vkEnumerateInstanceVersion = (PFN_vkEnumerateInstanceVersion)dlsym(g_loader, "vkEnumerateInstanceVersion");
}

VKAPI_ATTR VkResult VKAPI_CALL vkCreateInstance(const VkInstanceCreateInfo *ci, const VkAllocationCallbacks *a, VkInstance *out)
{
    load();
    if (!p_vkCreateInstance) return VK_ERROR_INITIALIZATION_FAILED;
    return p_vkCreateInstance(ci, a, out);
}

VKAPI_ATTR VkResult VKAPI_CALL vkEnumerateInstanceExtensionProperties(const char *layer, uint32_t *count, VkExtensionProperties *props)
{
    load();
    if (!p_vkEnumerateInstanceExtensionProperties) { *count = 0; return VK_SUCCESS; }
    return p_vkEnumerateInstanceExtensionProperties(layer, count, props);
}

VKAPI_ATTR VkResult VKAPI_CALL vkEnumerateInstanceLayerProperties(uint32_t *count, VkLayerProperties *props)
{
    load();
    if (!p_vkEnumerateInstanceLayerProperties) { *count = 0; return VK_SUCCESS; }
    return p_vkEnumerateInstanceLayerProperties(count, props);
}

VKAPI_ATTR VkResult VKAPI_CALL vkEnumerateInstanceVersion(uint32_t *version)
{
    load();
    if (!p_vkEnumerateInstanceVersion) { *version = VK_API_VERSION_1_0; return VK_SUCCESS; }
    return p_vkEnumerateInstanceVersion(version);
}

VKAPI_ATTR PFN_vkVoidFunction VKAPI_CALL vkGetInstanceProcAddr(VkInstance instance, const char *name)
{
    load();
    if (!p_vkGetInstanceProcAddr) return NULL;
    return p_vkGetInstanceProcAddr(instance, name);
}

// ---------------------------------------------------------------- diagnostics (neutral values)

__attribute__((visibility("default"))) unsigned long long vkshimSuccessfulPresents(void) { return 1; }
__attribute__((visibility("default"))) void vkshimRequestMaintenance(void) { }
__attribute__((visibility("default"))) void vkshimSetCacheDirectory(const char *path) { (void)path; }
__attribute__((visibility("default"))) int vkshimDeviceLost(void) { return 0; }
__attribute__((visibility("default"))) int vkshimTrimIdleCommandPool(void *device, unsigned long long pool)
{
    (void)device; (void)pool; return 0;
}

__attribute__((visibility("default"))) char *vkshimCompatibilitySummary(void)
{
    static char summary[256] = "vkshim-stub: linux x86-64, forwarding to the system Vulkan loader";
    return summary;
}

// No Android surface here; the desktop path creates its surface through GLFW.
__attribute__((visibility("default"))) VkResult vkshimCreateWindowSurface(VkInstance instance, void *window, VkSurfaceKHR *out)
{
    (void)instance; (void)window; (void)out;
    return VK_ERROR_EXTENSION_NOT_PRESENT;
}
