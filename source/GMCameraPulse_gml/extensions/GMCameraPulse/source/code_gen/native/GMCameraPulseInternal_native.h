// ##### extgen :: Auto-generated file do not edit!! #####

#pragma once
#include <cstdint>
#include <string_view>
#include <vector>
#include <array>
#include <optional>
#include "core/GMExtWire.h"

namespace gm_consts
{
}


namespace gm_enums
{
    enum class CameraPulseError : std::int32_t
    {
        Ok = 0,
        NotSupported = -1,
        InvalidArgument = -2,
        NoCamera = -3,
        Failed = -4
    };

    enum class CameraPulseState : std::int32_t
    {
        Off = 0,
        NoFinger = 1,
        HoldStill = 2,
        Searching = 3,
        Beating = 4
    };

    enum class CameraPulseEventType : std::int32_t
    {
        StateChanged = 0,
        Beat = 1,
        Ended = 2
    };

    enum class CameraPulseTestKind : std::int32_t
    {
        Room = 0,
        Finger = 1,
        RedThing = 2,
        Moving = 3
    };

}


namespace gm_structs
{
    struct CameraPulseEvent;
    struct CameraPulseInfo;
    struct CameraPulseTestResult;

    struct CameraPulseEvent
    {
        gm_enums::CameraPulseEventType type;
        gm_enums::CameraPulseState state;
        double bpm;
        double interval_ms;
        double age_ms;
        std::string message;
    };

    struct CameraPulseInfo
    {
        gm_enums::CameraPulseState state;
        std::int32_t camera;
        double bpm;
        double quality;
        double state_seconds;
        std::int32_t beats;
        std::int32_t pictures;
        double fps;
        double red;
        double green;
        double blue;
    };

    struct CameraPulseTestResult
    {
        gm_enums::CameraPulseState state;
        double bpm;
        double quality;
        std::int32_t beats;
        std::int32_t real_beats;
        std::int32_t matched;
        double worst_bpm_error;
        double first_beat;
        double beating_share;
    };

}

namespace gm::wire::codec
{
    template<>
    inline void writeValue<gm_structs::CameraPulseEvent>(gm::byteio::IByteWriter& _buf, const gm_structs::CameraPulseEvent& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.type);
        gm::wire::codec::writeValue(_buf, obj.state);
        gm::wire::codec::writeValue(_buf, obj.bpm);
        gm::wire::codec::writeValue(_buf, obj.interval_ms);
        gm::wire::codec::writeValue(_buf, obj.age_ms);
        gm::wire::codec::writeValue(_buf, obj.message);
    }

    template<>
    inline gm_structs::CameraPulseEvent readValue<gm_structs::CameraPulseEvent>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::CameraPulseEvent obj;
        obj.type = gm::wire::codec::readValue<gm_enums::CameraPulseEventType>(_buf);
        obj.state = gm::wire::codec::readValue<gm_enums::CameraPulseState>(_buf);
        obj.bpm = gm::wire::codec::readValue<double>(_buf);
        obj.interval_ms = gm::wire::codec::readValue<double>(_buf);
        obj.age_ms = gm::wire::codec::readValue<double>(_buf);
        obj.message = gm::wire::codec::readValue<std::string>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::CameraPulseInfo>(gm::byteio::IByteWriter& _buf, const gm_structs::CameraPulseInfo& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.state);
        gm::wire::codec::writeValue(_buf, obj.camera);
        gm::wire::codec::writeValue(_buf, obj.bpm);
        gm::wire::codec::writeValue(_buf, obj.quality);
        gm::wire::codec::writeValue(_buf, obj.state_seconds);
        gm::wire::codec::writeValue(_buf, obj.beats);
        gm::wire::codec::writeValue(_buf, obj.pictures);
        gm::wire::codec::writeValue(_buf, obj.fps);
        gm::wire::codec::writeValue(_buf, obj.red);
        gm::wire::codec::writeValue(_buf, obj.green);
        gm::wire::codec::writeValue(_buf, obj.blue);
    }

    template<>
    inline gm_structs::CameraPulseInfo readValue<gm_structs::CameraPulseInfo>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::CameraPulseInfo obj;
        obj.state = gm::wire::codec::readValue<gm_enums::CameraPulseState>(_buf);
        obj.camera = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.bpm = gm::wire::codec::readValue<double>(_buf);
        obj.quality = gm::wire::codec::readValue<double>(_buf);
        obj.state_seconds = gm::wire::codec::readValue<double>(_buf);
        obj.beats = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.pictures = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.fps = gm::wire::codec::readValue<double>(_buf);
        obj.red = gm::wire::codec::readValue<double>(_buf);
        obj.green = gm::wire::codec::readValue<double>(_buf);
        obj.blue = gm::wire::codec::readValue<double>(_buf);
        return obj;
    }

    template<>
    inline void writeValue<gm_structs::CameraPulseTestResult>(gm::byteio::IByteWriter& _buf, const gm_structs::CameraPulseTestResult& obj)
    {
        gm::wire::codec::writeValue(_buf, obj.state);
        gm::wire::codec::writeValue(_buf, obj.bpm);
        gm::wire::codec::writeValue(_buf, obj.quality);
        gm::wire::codec::writeValue(_buf, obj.beats);
        gm::wire::codec::writeValue(_buf, obj.real_beats);
        gm::wire::codec::writeValue(_buf, obj.matched);
        gm::wire::codec::writeValue(_buf, obj.worst_bpm_error);
        gm::wire::codec::writeValue(_buf, obj.first_beat);
        gm::wire::codec::writeValue(_buf, obj.beating_share);
    }

    template<>
    inline gm_structs::CameraPulseTestResult readValue<gm_structs::CameraPulseTestResult>(gm::byteio::BufferReader& _buf)
    {
        gm_structs::CameraPulseTestResult obj;
        obj.state = gm::wire::codec::readValue<gm_enums::CameraPulseState>(_buf);
        obj.bpm = gm::wire::codec::readValue<double>(_buf);
        obj.quality = gm::wire::codec::readValue<double>(_buf);
        obj.beats = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.real_beats = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.matched = gm::wire::codec::readValue<std::int32_t>(_buf);
        obj.worst_bpm_error = gm::wire::codec::readValue<double>(_buf);
        obj.first_beat = gm::wire::codec::readValue<double>(_buf);
        obj.beating_share = gm::wire::codec::readValue<double>(_buf);
        return obj;
    }

}

namespace gm::wire::details
{
    template<>
    struct gm_struct_traits<gm_structs::CameraPulseEvent>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 0;
    };

    template<>
    struct gm_struct_traits<gm_structs::CameraPulseInfo>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 1;
    };

    template<>
    struct gm_struct_traits<gm_structs::CameraPulseTestResult>
    {
        static constexpr bool is_gm_struct = true;
        static constexpr std::uint32_t codec_id = 2;
    };

}

std::string camera_pulse_get_version();
bool camera_pulse_is_supported();
std::string camera_pulse_last_error();
void camera_pulse_set_callback(const gm::wire::GMFunction& callback);
void camera_pulse_clear_callback();
std::int32_t camera_pulse_start(std::int32_t camera);
std::int32_t camera_pulse_stop();
std::int32_t camera_pulse_get_state();
double camera_pulse_get_bpm();
double camera_pulse_get_phase();
double camera_pulse_get_wave();
gm_structs::CameraPulseInfo camera_pulse_get_info();
void camera_pulse_shutdown();
std::int32_t camera_pulse_test_camera(bool on);
std::int32_t camera_pulse_test_finger(std::int32_t kind, double bpm, double noise);
gm_structs::CameraPulseTestResult camera_pulse_test_series(std::int32_t kind, double bpm, double noise, double seconds, double fps, std::int32_t seed);
