package com.samsung.android.rubin.sdk.module.inferenceengine.common;

import com.honeyspace.common.constants.ParserConstants;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class CommonKt {
    public static final <T extends Enum<T>> T enumFromString(String str, T t10) {
        k.m(str, "value");
        k.m(t10, ParserConstants.ATTR_GRID_DEFAULT);
        try {
            k.Y();
            throw null;
        } catch (IllegalArgumentException | NullPointerException unused) {
            return t10;
        }
    }
}
