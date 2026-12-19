package fc;

import android.content.Context;
import android.graphics.Point;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.iconview.style.DexIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FlipIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldCoverMainSyncIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldFrontIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldMainIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.PhoneIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.TabletIconStyleFactory;

/* JADX INFO: loaded from: classes2.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f11003a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Point f11004b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Point f11005c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final CombinedDexInfo f11006d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final DeviceStatusSource f11007e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f11008f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f11009g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final l f11010h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public IconStyle f11011i;

    public m(Context context, int i6, Point point, Point point2, CombinedDexInfo combinedDexInfo, boolean z2, DeviceStatusSource deviceStatusSource, boolean z3, boolean z9) {
        gi.k.m(context, "context");
        gi.k.m(combinedDexInfo, "combinedDexInfo");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        this.f11003a = context;
        this.f11004b = point;
        this.f11005c = point2;
        this.f11006d = combinedDexInfo;
        this.f11007e = deviceStatusSource;
        this.f11008f = z3;
        this.f11009g = z9;
        mm.j jVarG = gi.k.G(new r9.b(29, this));
        ModelFeature.Companion companion = ModelFeature.Companion;
        this.f11010h = companion.isTabletModel() ? new n(context, (WindowBounds) jVarG.getValue(), i6, z2, combinedDexInfo.isDexSpace()) : (companion.isFoldModel() && (z2 || deviceStatusSource.isMainState(z3))) ? new b(context, (WindowBounds) jVarG.getValue(), z2) : (companion.isFoldModel() && deviceStatusSource.isCoverState(z3)) ? new a(context, (WindowBounds) jVarG.getValue(), 0) : new a(context, (WindowBounds) jVarG.getValue(), 1);
        this.f11011i = a(new Point(Math.max(i6, b().x), b().y));
    }

    public final IconStyle a(Point point) {
        IconStyle iconStyle;
        Point point2 = new Point(Math.max(point.x, b().x), b().y);
        CombinedDexInfo combinedDexInfo = this.f11006d;
        boolean zIsDexSpace = combinedDexInfo.isDexSpace();
        Context context = this.f11003a;
        if (zIsDexSpace) {
            iconStyle = new DexIconStyleFactory(context).getIconStyle(point2, 0);
        } else {
            ModelFeature.Companion companion = ModelFeature.Companion;
            if (companion.isTabletModel()) {
                iconStyle = new TabletIconStyleFactory(context).getIconStyle(point2, 0);
                if (combinedDexInfo.isDockedTaskbar().getValue().booleanValue()) {
                    iconStyle.setHideLabel(true);
                }
            } else if (companion.isFlipModel()) {
                iconStyle = new FlipIconStyleFactory(context).getIconStyle(point2, 0);
            } else {
                if (!companion.isFoldModel()) {
                    iconStyle = new PhoneIconStyleFactory(context).getIconStyle(point2, 0);
                } else if (this.f11007e.isCoverState(this.f11008f)) {
                    iconStyle = new FoldFrontIconStyleFactory(context).getIconStyle(point2, 0);
                } else if (this.f11009g) {
                    iconStyle = new FoldCoverMainSyncIconStyleFactory(context).getIconStyle(new Point(Math.max(point.x, b().x * 2), b().y), 0);
                } else {
                    iconStyle = new FoldMainIconStyleFactory(context).getIconStyle(point2, 0);
                }
                iconStyle.setApplyThemeLabel(true);
            }
        }
        l lVar = this.f11010h;
        iconStyle.setIconPadding(new Point(((Number) lVar.f11001g.getValue()).intValue(), ((Number) lVar.f11002h.getValue()).intValue()));
        return iconStyle;
    }

    public final Point b() {
        return (this.f11009g || (ModelFeature.Companion.isFoldModel() && this.f11007e.isCoverState(this.f11008f))) ? this.f11005c : this.f11004b;
    }
}
