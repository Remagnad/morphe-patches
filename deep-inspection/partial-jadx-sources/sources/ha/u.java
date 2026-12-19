package ha;

import android.content.Context;
import android.graphics.Point;
import androidx.appcompat.widget.j4;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class u extends i {

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final int f13011b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final int f13012c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final int f13013d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public final int f13014e0;
    public final int f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final int f13015g0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(Context context, int i6, int i10, WindowBounds windowBounds, j4 j4Var, Point point) {
        float f10;
        float f11;
        super(context, i6, i10, windowBounds, j4Var, point);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(point, "cellLayoutStyleInfo");
        mm.j jVarN = i4.e.n(context, 5);
        GlobalSettingsDataSource globalSettingsDataSource = (GlobalSettingsDataSource) jVarN.getValue();
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        Integer num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()).getValue();
        int i11 = 0;
        boolean z2 = num != null && num.intValue() == 1;
        Integer num2 = (Integer) ((GlobalSettingsDataSource) jVarN.getValue()).get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_HINT()).getValue();
        boolean z3 = num2 != null && num2.intValue() == 0;
        int iJ = J(R.fraction.overlay_apps_page_side_padding_width_ratio_phone, i6);
        this.f13011b0 = iJ;
        this.f13012c0 = iJ;
        this.f13013d0 = J(R.fraction.overlay_apps_page_bottom_padding_height_ratio, i10);
        this.f13014e0 = J(R.fraction.overlay_apps_container_padding_top_fold_cover, i10);
        if (z2) {
            if (i6 > i10) {
                j4Var.c(point);
                f11 = i10;
                f10 = 0.0f;
            } else if (z3) {
                f10 = i10;
                f11 = 0.045f;
            } else {
                i11 = (int) (j4Var.c(point).f12925b * i10);
            }
            i11 = (int) (f10 * f11);
        }
        this.f0 = i11;
        this.f13015g0 = J(R.fraction.overlay_apps_workspace_height_ratio_phone, i10);
    }

    @Override // ha.a0, ha.n
    public final int K() {
        return this.f13015g0;
    }

    @Override // ha.a0, ha.n
    public final float a() {
        return 0.0f;
    }

    @Override // ha.n
    public final int b() {
        return this.f0;
    }

    @Override // ha.n
    public final int d() {
        return this.f13014e0;
    }

    @Override // ha.a0, ha.n
    public final int h() {
        return this.f13013d0;
    }

    @Override // ha.i, ha.a0, ha.n
    public final int i() {
        return this.f13011b0;
    }

    @Override // ha.i, ha.a0, ha.n
    public final int j() {
        return this.f13012c0;
    }
}
