// SPDX-License-Identifier: AGPL-3.0-or-later
#pragma once
#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>

typedef bool (*LVPageHandler)(void *context, const uint8_t *pixels, size_t width, size_t height, size_t stride);
bool LVDecode(const uint8_t *data, size_t length, bool embedded, const uint8_t *globals,
              size_t globalLength, void *context, LVPageHandler receive);
