package eb;

import android.graphics.Insets;
import android.graphics.Rect;
import android.util.Size;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.ui.common.iconview.IconView;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class c4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f9310a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Size f9311b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Size f9312c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Rect f9313d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IconView f9314e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f9315f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f9316g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f9317h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f9318i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Insets f9319j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f9320k;

    public c4(int[] iArr, Size size, Size size2, Rect rect, IconView iconView, int i6, int i10, int i11, boolean z2, Insets insets, int i12) {
        gi.k.m(rect, "cutout");
        gi.k.m(iconView, ParserConstants.ATTR_ICON);
        gi.k.m(insets, "insets");
        this.f9310a = iArr;
        this.f9311b = size;
        this.f9312c = size2;
        this.f9313d = rect;
        this.f9314e = iconView;
        this.f9315f = i6;
        this.f9316g = i10;
        this.f9317h = i11;
        this.f9318i = z2;
        this.f9319j = insets;
        this.f9320k = i12;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!gi.k.d(c4.class, obj != null ? obj.getClass() : null)) {
            return false;
        }
        gi.k.k(obj, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.presentation.PositionValidator.ValidatorData");
        c4 c4Var = (c4) obj;
        return Arrays.equals(this.f9310a, c4Var.f9310a) && gi.k.d(this.f9311b, c4Var.f9311b);
    }

    public final int hashCode() {
        return this.f9311b.hashCode() + (Arrays.hashCode(this.f9310a) * 31);
    }

    public final String toString() {
        StringBuilder sbT = android.support.v4.media.e.t("ValidatorData(iconLocation=", Arrays.toString(this.f9310a), ", windowSize=");
        sbT.append(this.f9311b);
        sbT.append(", containerSize=");
        sbT.append(this.f9312c);
        sbT.append(", cutout=");
        sbT.append(this.f9313d);
        sbT.append(", icon=");
        sbT.append(this.f9314e);
        sbT.append(", gapX=");
        sbT.append(this.f9315f);
        sbT.append(", gapY=");
        sbT.append(this.f9316g);
        sbT.append(", minGap=");
        sbT.append(this.f9317h);
        sbT.append(", isRtl=");
        sbT.append(this.f9318i);
        sbT.append(", insets=");
        sbT.append(this.f9319j);
        sbT.append(", minTop=");
        return com.honeyspace.ui.common.parser.a.l(sbT, this.f9320k, ")");
    }
}
