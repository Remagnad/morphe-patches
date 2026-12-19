package ha;

import android.content.Context;
import android.graphics.Point;
import androidx.appcompat.widget.j4;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends g {

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final int f13008a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final int f13009b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final int f13010c0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(Context context, int i6, int i10, WindowBounds windowBounds, j4 j4Var, Point point, int i11) {
        float f10;
        float f11;
        super(context, i6, i10, windowBounds, j4Var, point, i11);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(point, "cellLayoutStyleInfo");
        mm.j jVarN = i4.e.n(context, 4);
        GlobalSettingsDataSource globalSettingsDataSource = (GlobalSettingsDataSource) jVarN.getValue();
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        Integer num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()).getValue();
        int i12 = 0;
        boolean z2 = num != null && num.intValue() == 1;
        Integer num2 = (Integer) ((GlobalSettingsDataSource) jVarN.getValue()).get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_HINT()).getValue();
        boolean z3 = num2 != null && num2.intValue() == 0;
        this.f13008a0 = J(R.fraction.overlay_apps_container_padding_top_phone, i10);
        if (z2) {
            if (i6 > i10) {
                j4Var.c(point);
                f11 = i10;
                f10 = 0.0f;
            } else if (z3) {
                f10 = i10;
                f11 = 0.045f;
            } else {
                i12 = (int) (j4Var.c(point).f12925b * i10);
            }
            i12 = (int) (f10 * f11);
        }
        this.f13009b0 = i12;
        this.f13010c0 = J(R.fraction.overlay_apps_workspace_height_ratio_phone, i10);
    }

    @Override // ha.a0, ha.n
    public final int K() {
        return this.f13010c0;
    }

    @Override // ha.a0, ha.n
    public final float a() {
        return 0.0f;
    }

    @Override // ha.n
    public final int b() {
        return this.f13009b0;
    }

    @Override // ha.n
    public final int d() {
        return this.f13008a0;
    }

    @Override // ha.a0, ha.n
    public final int h() {
        return 0;
    }
}
