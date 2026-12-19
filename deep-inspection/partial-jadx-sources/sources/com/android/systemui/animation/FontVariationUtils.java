package com.android.systemui.animation;

import android.support.v4.media.e;
import dn.n;

/* JADX INFO: loaded from: classes.dex */
public final class FontVariationUtils {
    private boolean isUpdated;
    private int mWeight = -1;
    private int mWidth = -1;
    private int mOpticalSize = -1;
    private int mRoundness = -1;

    public static /* synthetic */ String updateFontVariation$default(FontVariationUtils fontVariationUtils, int i6, int i10, int i11, int i12, int i13, Object obj) {
        if ((i13 & 1) != 0) {
            i6 = -1;
        }
        if ((i13 & 2) != 0) {
            i10 = -1;
        }
        if ((i13 & 4) != 0) {
            i11 = -1;
        }
        if ((i13 & 8) != 0) {
            i12 = -1;
        }
        return fontVariationUtils.updateFontVariation(i6, i10, i11, i12);
    }

    public final String updateFontVariation(int i6, int i10, int i11, int i12) {
        this.isUpdated = false;
        if (i6 >= 0 && this.mWeight != i6) {
            this.isUpdated = true;
            this.mWeight = i6;
        }
        if (i10 >= 0 && this.mWidth != i10) {
            this.isUpdated = true;
            this.mWidth = i10;
        }
        if (i11 >= 0 && this.mOpticalSize != i11) {
            this.isUpdated = true;
            this.mOpticalSize = i11;
        }
        if (i12 >= 0 && this.mRoundness != i12) {
            this.isUpdated = true;
            this.mRoundness = i12;
        }
        int i13 = this.mWeight;
        String strL = i13 >= 0 ? e.l("'wght' ", i13) : "";
        if (this.mWidth >= 0) {
            String str = n.s0(strL) ? "" : ", ";
            strL = strL + str + "'wdth' " + this.mWidth;
        }
        if (this.mOpticalSize >= 0) {
            String str2 = n.s0(strL) ? "" : ", ";
            strL = strL + str2 + "'opsz' " + this.mOpticalSize;
        }
        if (this.mRoundness >= 0) {
            String str3 = n.s0(strL) ? "" : ", ";
            strL = strL + str3 + "'ROND' " + this.mRoundness;
        }
        return this.isUpdated ? strL : "";
    }
}
