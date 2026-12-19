#include <math.h>
#include <stdbool.h>

typedef struct { double min, max, initial; } DriftRange;
static const DriftRange ranges[] = {{.65, 1.65, 1}, {.1, 1, 1}, {0, 1, .32}, {.5, 30, 3}};
static inline double driftValue(int i, double value) {
    DriftRange r = ranges[i];
    return isfinite(value) ? fmax(r.min, fmin(value, r.max)) : r.initial;
}
static inline bool driftCanFade(bool down, bool tracking, bool panel, bool suspended) {
    return !down && !tracking && !panel && !suspended;
}
typedef enum { DriftNone, DriftWait, DriftSettings } DriftAction;
static inline DriftAction driftTap(bool pending, bool activate) {
    return !activate ? DriftNone : pending ? DriftSettings : DriftWait;
}
