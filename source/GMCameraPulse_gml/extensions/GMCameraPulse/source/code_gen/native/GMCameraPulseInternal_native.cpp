// ##### extgen :: Auto-generated file do not edit!! #####

#include "GMCameraPulseInternal_native.h"
#include "GMCameraPulseInternal_exports.h"

using namespace gm_structs;
using namespace gm::wire::codec;

static gm::runtime::DispatchQueue __dispatch_queue;

// Internal function used for fetching dispatched function calls to GML
GMEXPORT double __EXT_NATIVE__GMCameraPulse_invocation_handler(char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferWriter __bw{ __ret_buffer, static_cast<size_t>(__ret_buffer_length) };
    return __dispatch_queue.fetch(__bw);
}

GMEXPORT char* __EXT_NATIVE__camera_pulse_get_version()
{
    static std::string __result;
    __result = camera_pulse_get_version();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__camera_pulse_is_supported()
{
    auto&& __result = camera_pulse_is_supported();
    return static_cast<double>(__result);
}

GMEXPORT char* __EXT_NATIVE__camera_pulse_last_error()
{
    static std::string __result;
    __result = camera_pulse_last_error();
    return (char*)__result.c_str();
}

GMEXPORT double __EXT_NATIVE__camera_pulse_set_callback(char* __arg_buffer, double __arg_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: callback, type: Function
    gm::wire::GMFunction callback = gm::wire::codec::readFunction(__br, &__dispatch_queue);

    camera_pulse_set_callback(callback);
    return 0;
}

GMEXPORT double __EXT_NATIVE__camera_pulse_clear_callback()
{
    camera_pulse_clear_callback();
    return 0;
}

GMEXPORT double __EXT_NATIVE__camera_pulse_start(double camera)
{
    auto&& __result = camera_pulse_start(static_cast<std::int32_t>(camera));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__camera_pulse_stop()
{
    auto&& __result = camera_pulse_stop();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__camera_pulse_get_state()
{
    auto&& __result = camera_pulse_get_state();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__camera_pulse_get_bpm()
{
    auto&& __result = camera_pulse_get_bpm();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__camera_pulse_get_phase()
{
    auto&& __result = camera_pulse_get_phase();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__camera_pulse_get_wave()
{
    auto&& __result = camera_pulse_get_wave();
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__camera_pulse_get_info(char* __ret_buffer, double __ret_buffer_length)
{
    auto&& __result = camera_pulse_get_info();
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct CameraPulseInfo
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

GMEXPORT double __EXT_NATIVE__camera_pulse_shutdown()
{
    camera_pulse_shutdown();
    return 0;
}

GMEXPORT double __EXT_NATIVE__camera_pulse_test_camera(double on)
{
    auto&& __result = camera_pulse_test_camera(static_cast<bool>(on));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__camera_pulse_test_finger(double kind, double bpm, double noise)
{
    auto&& __result = camera_pulse_test_finger(static_cast<std::int32_t>(kind), static_cast<double>(bpm), static_cast<double>(noise));
    return static_cast<double>(__result);
}

GMEXPORT double __EXT_NATIVE__camera_pulse_test_series(char* __arg_buffer, double __arg_buffer_length, char* __ret_buffer, double __ret_buffer_length)
{
    gm::byteio::BufferReader __br{__arg_buffer, static_cast<size_t>(__arg_buffer_length)};

    // field: kind, type: Int32
    std::int32_t kind = gm::wire::codec::readValue<std::int32_t>(__br);

    // field: bpm, type: Float64
    double bpm = gm::wire::codec::readValue<double>(__br);

    // field: noise, type: Float64
    double noise = gm::wire::codec::readValue<double>(__br);

    // field: seconds, type: Float64
    double seconds = gm::wire::codec::readValue<double>(__br);

    // field: fps, type: Float64
    double fps = gm::wire::codec::readValue<double>(__br);

    // field: seed, type: Int32
    std::int32_t seed = gm::wire::codec::readValue<std::int32_t>(__br);

    auto&& __result = camera_pulse_test_series(kind, bpm, noise, seconds, fps, seed);
    gm::byteio::BufferWriter __bw{__ret_buffer, static_cast<size_t>(__ret_buffer_length)};

    // return: __result, type: struct CameraPulseTestResult
    gm::wire::codec::writeValue(__bw, __result);
    return 0;
}

