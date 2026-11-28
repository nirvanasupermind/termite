#ifndef TERFLOAT_H
#define TERFLOAT_H

#include <cstdint>
#include <string>
#include <utility>

#include "tryte.h"
#include "word.h"

namespace termite {
    class TerFloat {
    public:
        Word significand;
        // The exponent is actually only 8 trits, but stored as a word internally due to overflow
        Word exponent;
        static const TerFloat ZERO;
        static const TerFloat HALF;
        static const TerFloat ONE;
        static const TerFloat THREE_HALVES;
        static const TerFloat PI;
        static const TerFloat TWO_PI;
        static const TerFloat HALF_PI;
        static const TerFloat QUARTER_PI;
        static const TerFloat SQRT2_MINUS_1;
        static const TerFloat NEGATIVE_INFINITY;
        static const TerFloat POSITIVE_INFINITY;
        static const TerFloat NAN_;
        static const Word REC_LOOKUP_TABLE[162];
        static const Word RSQRT_LOOKUP_TABLE[162];
        static const Word MIN_FLOAT_SIG;
        static const Word NEG_MIN_FLOAT_SIG;
        static const Word MAX_FLOAT_SIG;
        static const Word NEG_MAX_FLOAT_SIG;
        static constexpr int32_t SPECIAL_EXP = 3280;
        static constexpr int32_t MAX_FINITE_EXP = 3279;
        static constexpr int32_t MIN_FINITE_EXP = -3280;


        TerFloat();
        TerFloat(Word significand, Word exponent, bool should_normalize = true); // Not const& because I copy and modify them
        static TerFloat from_double(double n);
        void normalize();
        TerFloat operator-() const;
        TerFloat operator+(const TerFloat& other) const;
        TerFloat operator-(const TerFloat& other) const;
        TerFloat operator*(const TerFloat& other) const;
        TerFloat rec() const;
        TerFloat operator/(const TerFloat& other) const;
        TerFloat operator%(const TerFloat& other) const;
        TerFloat rsqrt() const;
        TerFloat sqrt() const;
        double to_double() const;
        TerFloat floor() const;
        TerFloat sin() const;
        TerFloat cos() const;
        TerFloat tan() const;
        TerFloat atan() const;
        TerFloat exp() const;
        TerFloat log() const;
        TerFloat abs() const;
        bool is_nan() const;
        bool is_inf() const;
        bool is_finite() const;
        bool is_inf_or_nan() const;
        bool operator==(const TerFloat& other) const;
        bool operator!=(const TerFloat& other) const;
        bool operator<(const TerFloat& other) const;
        bool operator<=(const TerFloat& other) const;
        bool operator>(const TerFloat& other) const;
        bool operator>=(const TerFloat& other) const;
        std::string to_str() const;
    };
} // namespace termite

#endif