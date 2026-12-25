// SPDX-License-Identifier: AGPL-3.0-or-later
#include "Decode.h"
#include "jbig2.h"
#include <stdlib.h>

// Independent per-request budget, shared between the image and its dictionary.
typedef struct {
    Jbig2Allocator base;
    size_t remaining;
    bool failed;
} State;

typedef union {
    max_align_t alignment;
    size_t size;
} Block;

static void *resizeBlock(Jbig2Allocator *allocator, void *ptr, size_t size) {
    State *state = (State *)allocator;
    Block *old = ptr ? (Block *)ptr - 1 : NULL;
    size_t available = state->remaining + (old ? old->size : 0);
    if (size > available || available - size < sizeof(Block)) {
        state->failed = true;
        return NULL;
    }
    Block *next = realloc(old, sizeof(Block) + size);
    if (!next) {
        state->failed = true;
        return NULL;
    }
    next->size = sizeof(Block) + size;
    state->remaining = available - next->size;
    return next + 1;
}

static void *allocBlock(Jbig2Allocator *allocator, size_t size) {
    return resizeBlock(allocator, NULL, size);
}

static void freeBlock(Jbig2Allocator *allocator, void *ptr) {
    if (!ptr) return;
    Block *block = (Block *)ptr - 1;
    ((State *)allocator)->remaining += block->size;
    free(block);
}

static void diagnostic(void *opaque, const char *message, Jbig2Severity level, uint32_t segment) {
    if (level == JBIG2_SEVERITY_FATAL) ((State *)opaque)->failed = true;
}

bool LVDecode(const uint8_t *data, size_t length, bool embedded, const uint8_t *globals,
              size_t globalLength, void *context, LVPageHandler receive) {
    State state = {{allocBlock, freeBlock, resizeBlock}, 128 * 1024 * 1024, false};
    Jbig2Ctx *dictionary = NULL, *decoder = NULL;
    size_t count = 0;
    bool ok = false;
    if (globalLength) {
        dictionary = jbig2_ctx_new(&state.base, JBIG2_OPTIONS_EMBEDDED, NULL, diagnostic, &state);
        if (!dictionary || jbig2_data_in(dictionary, globals, globalLength) < 0 || state.failed) goto done;
    }
    decoder = jbig2_ctx_new(&state.base, embedded ? JBIG2_OPTIONS_EMBEDDED : 0,
                            dictionary ? jbig2_make_global_ctx(dictionary) : NULL, diagnostic, &state);
    if (!decoder || jbig2_data_in(decoder, data, length) < 0 || state.failed) goto done;
    if (jbig2_complete_page(decoder) < 0 || state.failed) goto done;
    Jbig2Image *page;
    while ((page = jbig2_page_out(decoder))) {
        bool accepted = page->data && receive(context, page->data, page->width, page->height, page->stride);
        jbig2_release_page(decoder, page);
        if (!accepted || state.failed) goto done;
        count++;
    }
    ok = count > 0 && !state.failed;
done:
    if (decoder) jbig2_ctx_free(decoder);
    if (dictionary) jbig2_ctx_free(dictionary);
    return ok;
}
