package com.android.systemui.animation;

import android.text.Layout;

/* JADX INFO: loaded from: classes.dex */
public final class TextInterpolatorKt {
    /* JADX INFO: Access modifiers changed from: private */
    public static final float getDrawOrigin(Layout layout, int i6) {
        return layout.getParagraphDirection(i6) == 1 ? layout.getLineLeft(i6) : layout.getLineRight(i6);
    }
}
