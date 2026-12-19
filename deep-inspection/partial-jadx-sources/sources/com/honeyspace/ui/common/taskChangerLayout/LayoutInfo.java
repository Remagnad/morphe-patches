package com.honeyspace.ui.common.taskChangerLayout;

import com.honeyspace.ui.common.R;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class LayoutInfo {
    private final int foldCover;
    private final int foldMain;
    private final int phone;
    private final int tablet;
    public static final Companion Companion = new Companion(null);
    private static final LayoutInfo DEFAULT_ZERO = new LayoutInfo(R.integer.default_zero);
    private static final LayoutInfo DEFAULT_ONE = new LayoutInfo(R.integer.default_one);

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final LayoutInfo getDEFAULT_ONE() {
            return LayoutInfo.DEFAULT_ONE;
        }

        public final LayoutInfo getDEFAULT_ZERO() {
            return LayoutInfo.DEFAULT_ZERO;
        }
    }

    public LayoutInfo(int i6, int i10, int i11, int i12) {
        this.phone = i6;
        this.tablet = i10;
        this.foldMain = i11;
        this.foldCover = i12;
    }

    public static /* synthetic */ LayoutInfo copy$default(LayoutInfo layoutInfo, int i6, int i10, int i11, int i12, int i13, Object obj) {
        if ((i13 & 1) != 0) {
            i6 = layoutInfo.phone;
        }
        if ((i13 & 2) != 0) {
            i10 = layoutInfo.tablet;
        }
        if ((i13 & 4) != 0) {
            i11 = layoutInfo.foldMain;
        }
        if ((i13 & 8) != 0) {
            i12 = layoutInfo.foldCover;
        }
        return layoutInfo.copy(i6, i10, i11, i12);
    }

    public final int component1() {
        return this.phone;
    }

    public final int component2() {
        return this.tablet;
    }

    public final int component3() {
        return this.foldMain;
    }

    public final int component4() {
        return this.foldCover;
    }

    public final LayoutInfo copy(int i6, int i10, int i11, int i12) {
        return new LayoutInfo(i6, i10, i11, i12);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof LayoutInfo)) {
            return false;
        }
        LayoutInfo layoutInfo = (LayoutInfo) obj;
        return this.phone == layoutInfo.phone && this.tablet == layoutInfo.tablet && this.foldMain == layoutInfo.foldMain && this.foldCover == layoutInfo.foldCover;
    }

    public final int getFoldCover() {
        return this.foldCover;
    }

    public final int getFoldMain() {
        return this.foldMain;
    }

    public final int getPhone() {
        return this.phone;
    }

    public final int getTablet() {
        return this.tablet;
    }

    public int hashCode() {
        return Integer.hashCode(this.foldCover) + e.e(this.foldMain, e.e(this.tablet, Integer.hashCode(this.phone) * 31, 31), 31);
    }

    public final int resInfo(int i6) {
        if (i6 == 0) {
            return this.tablet;
        }
        if (i6 != 1) {
            return i6 != 2 ? this.phone : this.foldCover;
        }
        return this.foldMain;
    }

    public String toString() {
        int i6 = this.phone;
        int i10 = this.tablet;
        int i11 = this.foldMain;
        int i12 = this.foldCover;
        StringBuilder sbS = android.support.v4.media.e.s("LayoutInfo(phone=", i6, ", tablet=", i10, ", foldMain=");
        sbS.append(i11);
        sbS.append(", foldCover=");
        sbS.append(i12);
        sbS.append(")");
        return sbS.toString();
    }

    public LayoutInfo(int i6) {
        this(i6, i6, i6, i6);
    }
}
