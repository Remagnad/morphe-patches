package com.honeyspace.ui.common.drag;

import android.content.res.Resources;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.R;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class OutlineStyleProvider {
    public static final Companion Companion = new Companion(null);
    private static final int INVALID_ID = -1;
    private final int color;
    private final IconStyle iconStyle;
    private final boolean isSpannable;
    private final boolean isTargetSizeNeeded;
    private final Resources resources;
    private final int spanX;
    private final int spanY;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public OutlineStyleProvider(Resources resources, IconStyle iconStyle, boolean z2, int i6, int i10, Integer num, int i11, boolean z3) {
        k.m(resources, "resources");
        this.resources = resources;
        this.iconStyle = iconStyle;
        this.isSpannable = z2;
        this.spanX = i6;
        this.spanY = i10;
        this.isTargetSizeNeeded = z3;
        this.color = iconStyle != null ? iconStyle.getTextColor() : num != null ? num.intValue() : i11 == -1 ? resources.getColor(R.color.home_title_color, null) : resources.getColor(i11, null);
    }

    public final int getColor() {
        return this.color;
    }

    public final IconStyle getIconStyle() {
        return this.iconStyle;
    }

    public final Resources getResources() {
        return this.resources;
    }

    public final int getSpanX() {
        return this.spanX;
    }

    public final int getSpanY() {
        return this.spanY;
    }

    public final boolean isSpannable() {
        return this.isSpannable;
    }

    public final boolean isTargetSizeNeeded() {
        return this.isTargetSizeNeeded;
    }

    public /* synthetic */ OutlineStyleProvider(Resources resources, IconStyle iconStyle, boolean z2, int i6, int i10, Integer num, int i11, boolean z3, int i12, f fVar) {
        this(resources, (i12 & 2) != 0 ? null : iconStyle, (i12 & 4) != 0 ? false : z2, (i12 & 8) != 0 ? 1 : i6, (i12 & 16) == 0 ? i10 : 1, (i12 & 32) == 0 ? num : null, (i12 & 64) != 0 ? -1 : i11, (i12 & 128) == 0 ? z3 : false);
    }
}
