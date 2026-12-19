package ha;

import android.content.Context;
import android.graphics.Point;
import androidx.appcompat.widget.j4;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.sdk.source.entity.ThemeItem;
import com.honeyspace.ui.common.iconview.style.AbsIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FlipIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldCoverMainSyncIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldFrontIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.FoldMainIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.PhoneIconStyleFactory;
import com.honeyspace.ui.common.iconview.style.TabletIconStyleFactory;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class q implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f12988e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f12989h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoverSyncHelper f12990i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final o f12991j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final DeviceStatusSource f12992k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Point f12993l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f12994m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final mm.j f12995n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final mm.j f12996o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final n f12997p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Integer f12998q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public IconStyle f12999r;

    /* JADX WARN: Code duplicated, block: B:53:0x020e  */
    /* JADX WARN: Code duplicated, block: B:56:0x023a  */
    /* JADX WARN: Code duplicated, block: B:61:0x0261  */
    /* JADX WARN: Code duplicated, block: B:63:0x026b  */
    /* JADX WARN: Code duplicated, block: B:66:0x0282  */
    /* JADX WARN: Code duplicated, block: B:69:? A[RETURN, SYNTHETIC] */
    public q(Context context, boolean z2, CoverSyncHelper coverSyncHelper, o oVar, DeviceStatusSource deviceStatusSource, Point point, int i6, boolean z3, TaskbarUtil taskbarUtil) {
        n a0Var;
        n sVar;
        n gVar;
        IconStyle iconStyle;
        int color;
        Point point2 = point;
        gi.k.m(context, "context");
        gi.k.m(coverSyncHelper, "coverSyncHelper");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(taskbarUtil, "taskbarUtil");
        this.f12988e = context;
        this.f12989h = z2;
        this.f12990i = coverSyncHelper;
        this.f12991j = oVar;
        this.f12992k = deviceStatusSource;
        this.f12993l = point2;
        this.f12994m = "ApplistLayoutStyle";
        this.f12995n = gi.k.G(new p(this, 1));
        this.f12996o = gi.k.G(new p(this, 0));
        o oVar2 = o.TABLET;
        int i10 = oVar == oVar2 ? c().getScreenSizeIncludeCutout().x : c().getBaseScreenSize().x;
        int height = oVar == oVar2 ? z3 ? c().getHeight() - taskbarUtil.getTaskbarHeight(context) : c().getScreenSizeIncludeCutout().y : c().getBaseScreenSize().y;
        c().isLandscape();
        if (!z2) {
            int iOrdinal = oVar.ordinal();
            if (iOrdinal != 0) {
                if (iOrdinal == 1) {
                    sVar = z3 ? new s(context, i10, height, c(), new j4(oVar, false, false, 6), point, taskbarUtil) : new d0(context, i10, height, c(), new j4(oVar, false, false, 6), point);
                } else if (iOrdinal != 2) {
                    if (iOrdinal != 3) {
                        throw new androidx.fragment.app.y();
                    }
                } else {
                    if (!deviceStatusSource.isCoverState(z2)) {
                        if (coverSyncHelper.isCoverSyncedDisplay(z2)) {
                            gVar = new g(context, i10, height, c(), new j4(oVar, true, false, 4), point, i6);
                        } else {
                            sVar = new k(context, i10, height, c(), new j4(oVar, false, false, 6), point);
                        }
                        a0Var = gVar;
                        this.f12997p = a0Var;
                        iconStyle = a(context).getIconStyle(coverSyncHelper.isCoverSyncedDisplay(z2) ? new Point(point2.x * 2, point2.y) : point2, 0);
                        iconStyle.setIconPadding(new Point(a0Var.w(), a0Var.x()));
                        iconStyle.setApplyThemeLabel(true);
                        if (!b().isDefaultTheme() && b().loadDrawable(ThemeItem.TITLE_BACKGROUND) != null) {
                            iconStyle.setTextColor(b().loadColor(ThemeItem.HOME_TITLE_COLOR));
                        }
                        this.f12998q = Integer.valueOf(iconStyle.getIconSize());
                        this.f12999r = iconStyle;
                        if (z2) {
                            if (!b().isDefaultTheme() || b().loadDrawable(ThemeItem.TITLE_BACKGROUND) == null) {
                                color = context.getResources().getColor(R.color.app_label_color, null);
                            } else {
                                color = b().loadColor(ThemeItem.HOME_TITLE_COLOR);
                            }
                            iconStyle.setTextColor(color);
                        }
                    }
                    sVar = new i(context, i10, height, c(), new j4(oVar, false, true, 2), point);
                }
            }
            a0Var = new a0(context, i10, height, c(), new j4(oVar, false, false, 6), point);
            this.f12997p = a0Var;
            iconStyle = a(context).getIconStyle(coverSyncHelper.isCoverSyncedDisplay(z2) ? new Point(point2.x * 2, point2.y) : point2, 0);
            iconStyle.setIconPadding(new Point(a0Var.w(), a0Var.x()));
            iconStyle.setApplyThemeLabel(true);
            if (!b().isDefaultTheme()) {
                iconStyle.setTextColor(b().loadColor(ThemeItem.HOME_TITLE_COLOR));
            }
            this.f12998q = Integer.valueOf(iconStyle.getIconSize());
            this.f12999r = iconStyle;
            if (z2) {
                if (b().isDefaultTheme()) {
                    color = context.getResources().getColor(R.color.app_label_color, null);
                } else {
                    color = context.getResources().getColor(R.color.app_label_color, null);
                }
                iconStyle.setTextColor(color);
            }
        }
        int iOrdinal2 = oVar.ordinal();
        if (iOrdinal2 == 0) {
            sVar = new w(context, i10, height, c(), new j4(oVar, false, false, 6), point);
        } else if (iOrdinal2 == 1) {
            sVar = new y(context, i10, height, c(), new j4(oVar, false, false, 6), point);
        } else if (iOrdinal2 != 2) {
            if (iOrdinal2 != 3) {
                throw new androidx.fragment.app.y();
            }
            sVar = new w(context, i10, height, c(), new j4(oVar, false, false, 6), point);
        } else {
            sVar = deviceStatusSource.isCoverState(z2) ? new u(context, i10, height, c(), new j4(oVar, false, true, 2), point) : coverSyncHelper.isCoverSyncedDisplay(z2) ? new t(context, i10, height, c(), new j4(oVar, true, false, 4), point, i6) : new v(context, i10, height, c(), new j4(oVar, false, false, 6), point);
        }
        gVar = sVar;
        a0Var = gVar;
        this.f12997p = a0Var;
        iconStyle = a(context).getIconStyle(coverSyncHelper.isCoverSyncedDisplay(z2) ? new Point(point2.x * 2, point2.y) : point2, 0);
        iconStyle.setIconPadding(new Point(a0Var.w(), a0Var.x()));
        iconStyle.setApplyThemeLabel(true);
        if (!b().isDefaultTheme()) {
            iconStyle.setTextColor(b().loadColor(ThemeItem.HOME_TITLE_COLOR));
        }
        this.f12998q = Integer.valueOf(iconStyle.getIconSize());
        this.f12999r = iconStyle;
        if (z2) {
            if (b().isDefaultTheme()) {
                color = context.getResources().getColor(R.color.app_label_color, null);
            } else {
                color = context.getResources().getColor(R.color.app_label_color, null);
            }
            iconStyle.setTextColor(color);
        }
    }

    public final AbsIconStyleFactory a(Context context) {
        int iOrdinal = this.f12991j.ordinal();
        if (iOrdinal == 0) {
            return new PhoneIconStyleFactory(context);
        }
        if (iOrdinal == 1) {
            return new TabletIconStyleFactory(context);
        }
        if (iOrdinal != 2) {
            if (iOrdinal == 3) {
                return new FlipIconStyleFactory(context);
            }
            throw new androidx.fragment.app.y();
        }
        DeviceStatusSource deviceStatusSource = this.f12992k;
        boolean z2 = this.f12989h;
        if (deviceStatusSource.isCoverState(z2)) {
            return new FoldFrontIconStyleFactory(context);
        }
        return this.f12990i.isCoverSyncedDisplay(z2) ? new FoldCoverMainSyncIconStyleFactory(context) : new FoldMainIconStyleFactory(context);
    }

    public final OpenThemeDataSource b() {
        return (OpenThemeDataSource) this.f12996o.getValue();
    }

    public final WindowBounds c() {
        return (WindowBounds) this.f12995n.getValue();
    }

    public final void d() {
        LogTagBuildersKt.info(this, "updateIconStyle() deviceType: " + this.f12991j);
        AbsIconStyleFactory absIconStyleFactoryA = a(this.f12988e);
        boolean zIsCoverSyncedDisplay = this.f12990i.isCoverSyncedDisplay(this.f12989h);
        Point point = this.f12993l;
        if (zIsCoverSyncedDisplay) {
            point = new Point(point.x * 2, point.y);
        }
        IconStyle iconStyle = absIconStyleFactoryA.getIconStyle(point, 0);
        n nVar = this.f12997p;
        iconStyle.setIconPadding(new Point(nVar.w(), nVar.x()));
        iconStyle.setApplyThemeLabel(true);
        if (!b().isDefaultTheme() && b().loadDrawable(ThemeItem.TITLE_BACKGROUND) != null) {
            iconStyle.setTextColor(b().loadColor(ThemeItem.HOME_TITLE_COLOR));
        }
        this.f12998q = Integer.valueOf(iconStyle.getIconSize());
        this.f12999r = iconStyle;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f12994m;
    }
}
