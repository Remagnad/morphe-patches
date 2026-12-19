package com.honeyspace.ui.common.util;

import android.graphics.ColorFilter;
import android.graphics.LightingColorFilter;

/* JADX INFO: loaded from: classes2.dex */
public final class ColorMaker {
    public static final Companion Companion = new Companion(null);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }

        public final ColorFilter makeColorTintColorFilter(int i6, float f10) {
            return new LightingColorFilter(r0.a.d(f10, -1, 0), r0.a.d(f10, 0, i6));
        }
    }
}
