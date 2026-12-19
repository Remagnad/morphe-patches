package ha;

import android.content.Context;
import android.graphics.Point;
import androidx.appcompat.widget.j4;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends a0 {
    public final int Q;
    public final int R;
    public final int S;
    public final int T;
    public final int U;
    public final int V;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(Context context, int i6, int i10, WindowBounds windowBounds, j4 j4Var, Point point) {
        float f10;
        float f11;
        super(context, i6, i10, windowBounds, j4Var, point);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        gi.k.m(point, "cellLayoutStyleInfo");
        mm.j jVarN = i4.e.n(context, 7);
        GlobalSettingsDataSource globalSettingsDataSource = (GlobalSettingsDataSource) jVarN.getValue();
        GlobalSettingKeys globalSettingKeys = GlobalSettingKeys.INSTANCE;
        Integer num = (Integer) globalSettingsDataSource.get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()).getValue();
        int i11 = 0;
        boolean z2 = num != null && num.intValue() == 1;
        Integer num2 = (Integer) ((GlobalSettingsDataSource) jVarN.getValue()).get(globalSettingKeys.getNAVIGATION_BAR_GESTURE_HINT()).getValue();
        boolean z3 = num2 != null && num2.intValue() == 0;
        int iJ = J(R.fraction.overlay_apps_page_side_padding_width_ratio_phone, i6);
        this.Q = iJ;
        this.R = iJ;
        this.S = J(R.fraction.overlay_apps_page_bottom_padding_height_ratio, i10);
        this.T = J(R.fraction.overlay_apps_container_padding_top_phone, i10);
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
        this.U = i11;
        this.V = J(R.fraction.overlay_apps_workspace_height_ratio_phone, i10);
    }

    @Override // ha.a0, ha.n
    public final int K() {
        return this.V;
    }

    @Override // ha.a0, ha.n
    public final float a() {
        return 0.0f;
    }

    @Override // ha.n
    public final int b() {
        return this.U;
    }

    @Override // ha.n
    public final int d() {
        return this.T;
    }

    @Override // ha.a0, ha.n
    public final int h() {
        return this.S;
    }

    @Override // ha.a0, ha.n
    public final int i() {
        return this.Q;
    }

    @Override // ha.a0, ha.n
    public final int j() {
        return this.R;
    }
}
