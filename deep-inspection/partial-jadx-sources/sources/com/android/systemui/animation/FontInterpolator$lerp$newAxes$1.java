package com.android.systemui.animation;

import android.util.MathUtils;
import kotlin.jvm.internal.k;
import um.f;

/* JADX INFO: loaded from: classes.dex */
public final class FontInterpolator$lerp$newAxes$1 extends k implements f {
    final /* synthetic */ float $progress;
    final /* synthetic */ FontInterpolator this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FontInterpolator$lerp$newAxes$1(float f10, FontInterpolator fontInterpolator) {
        super(3);
        this.$progress = f10;
        this.this$0 = fontInterpolator;
    }

    @Override // um.f
    public final Float invoke(String str, Float f10, Float f11) {
        float fLerp;
        gi.k.m(str, "tag");
        if (gi.k.d(str, "wght")) {
            fLerp = MathUtils.lerp(f10 != null ? f10.floatValue() : 400.0f, f11 != null ? f11.floatValue() : 400.0f, this.$progress);
        } else if (gi.k.d(str, "ital")) {
            fLerp = this.this$0.adjustItalic(MathUtils.lerp(f10 != null ? f10.floatValue() : 0.0f, f11 != null ? f11.floatValue() : 0.0f, this.$progress));
        } else {
            if (!((f10 == null || f11 == null) ? false : true)) {
                throw new IllegalArgumentException("Unable to interpolate due to unknown default axes value : ".concat(str).toString());
            }
            fLerp = MathUtils.lerp(f10.floatValue(), f11.floatValue(), this.$progress);
        }
        return Float.valueOf(fLerp);
    }
}
