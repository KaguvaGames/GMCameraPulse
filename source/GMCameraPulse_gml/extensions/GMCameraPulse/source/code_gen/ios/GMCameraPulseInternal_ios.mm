// ##### extgen :: Auto-generated file do not edit!! #####

#import "GMCameraPulseInternal_ios.h"
#import "native/GMCameraPulseInternal_exports.h"
#import <objc/runtime.h>


extern "C" const char* extOptGetString(char* _ext, char* _opt);

// Adapter: matches const signature expected by the C++ API
static const char* ExtOptGetString(const char* ext, const char* opt)
{
    return extOptGetString(const_cast<char*>(ext), const_cast<char*>(opt));
}

static BOOL GMIsSubclassOf(Class cls, Class base)
{
    for (Class c = cls; c != Nil; c = class_getSuperclass(c)) {
        if (c == base) return YES;
    }
    return NO;
}

static void GMInjectSelectorsIntoSubclass(Class subclass, Class base)
{
    // Build set of methods already defined on subclass
    unsigned subCount = 0;
    Method *subList = class_copyMethodList(subclass, &subCount);

    CFMutableSetRef owned = CFSetCreateMutable(kCFAllocatorDefault, 0, NULL);
    for (unsigned i = 0; i < subCount; ++i) {
        CFSetAddValue(owned, method_getName(subList[i]));
    }

    // Walk base class methods
    unsigned baseCount = 0;
    Method *baseList = class_copyMethodList(base, &baseCount);

    for (unsigned i = 0; i < baseCount; ++i) {
        SEL sel = method_getName(baseList[i]);
        const char *name = sel_getName(sel);

        // Only inject extension selectors (methods prefixed with __EXT_NATIVE__)
        if (!name || strncmp(name, "__EXT_NATIVE__", 13) != 0) continue;

        // Add only if subclass doesn't already have it
        if (!CFSetContainsValue(owned, sel)) {
            IMP imp = method_getImplementation(baseList[i]);
            const char *types = method_getTypeEncoding(baseList[i]);
            if (class_addMethod(subclass, sel, imp, types)) {
                CFSetAddValue(owned, sel);
            }
        }
    }

    if (subList) free(subList);
    if (baseList) free(baseList);
    if (owned) CFRelease(owned);
}

@implementation GMCameraPulseInternal

+ (void)load
{
    // Find all loaded classes
    int num = objc_getClassList(NULL, 0);
    if (num <= 0) return;

    Class *classes = (Class *)malloc(sizeof(Class) * (unsigned)num);
    num = objc_getClassList(classes, num);

    Class base = [GMCameraPulseInternal class];

    for (int i = 0; i < num; ++i) {
        Class cls = classes[i];
        if (cls == base) continue;

        // We only care about direct or indirect subclasses
        if (GMIsSubclassOf(cls, base)) {
            GMInjectSelectorsIntoSubclass(cls, base);
        }
    }

    free(classes);

    gm::details::GMRTRunnerInterface ri{};
    ri.ExtOptGetString = &ExtOptGetString;
    GMExtensionInitialise(&ri, sizeof(ri));
}

- (char*)__EXT_NATIVE__camera_pulse_get_version
{
    return __EXT_NATIVE__camera_pulse_get_version();
}
- (double)__EXT_NATIVE__camera_pulse_is_supported
{
    return __EXT_NATIVE__camera_pulse_is_supported();
}
- (char*)__EXT_NATIVE__camera_pulse_last_error
{
    return __EXT_NATIVE__camera_pulse_last_error();
}
- (double)__EXT_NATIVE__camera_pulse_set_callback:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__camera_pulse_set_callback(__arg_buffer, __arg_buffer_length);
}
- (double)__EXT_NATIVE__camera_pulse_clear_callback
{
    return __EXT_NATIVE__camera_pulse_clear_callback();
}
- (double)__EXT_NATIVE__camera_pulse_start:(double)camera
{
    return __EXT_NATIVE__camera_pulse_start(camera);
}
- (double)__EXT_NATIVE__camera_pulse_stop
{
    return __EXT_NATIVE__camera_pulse_stop();
}
- (double)__EXT_NATIVE__camera_pulse_get_state
{
    return __EXT_NATIVE__camera_pulse_get_state();
}
- (double)__EXT_NATIVE__camera_pulse_get_bpm
{
    return __EXT_NATIVE__camera_pulse_get_bpm();
}
- (double)__EXT_NATIVE__camera_pulse_get_phase
{
    return __EXT_NATIVE__camera_pulse_get_phase();
}
- (double)__EXT_NATIVE__camera_pulse_get_wave
{
    return __EXT_NATIVE__camera_pulse_get_wave();
}
- (double)__EXT_NATIVE__camera_pulse_get_info:(char*)__ret_buffer arg1:(double)__ret_buffer_length
{
    return __EXT_NATIVE__camera_pulse_get_info(__ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__camera_pulse_shutdown
{
    return __EXT_NATIVE__camera_pulse_shutdown();
}
- (double)__EXT_NATIVE__camera_pulse_test_camera:(double)on
{
    return __EXT_NATIVE__camera_pulse_test_camera(on);
}
- (double)__EXT_NATIVE__camera_pulse_test_finger:(double)kind arg1:(double)bpm arg2:(double)noise
{
    return __EXT_NATIVE__camera_pulse_test_finger(kind, bpm, noise);
}
- (double)__EXT_NATIVE__camera_pulse_test_series:(char*)__arg_buffer arg1:(double)__arg_buffer_length arg2:(char*)__ret_buffer arg3:(double)__ret_buffer_length
{
    return __EXT_NATIVE__camera_pulse_test_series(__arg_buffer, __arg_buffer_length, __ret_buffer, __ret_buffer_length);
}
- (double)__EXT_NATIVE__GMCameraPulse_invocation_handler:(char*)__arg_buffer arg1:(double)__arg_buffer_length
{
    return __EXT_NATIVE__GMCameraPulse_invocation_handler(__arg_buffer, __arg_buffer_length);
}
@end

