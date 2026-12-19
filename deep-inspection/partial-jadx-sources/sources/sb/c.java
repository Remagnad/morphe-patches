package sb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public class c extends f {
    public final int A;
    public final int B;
    public final int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f22369x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f22370y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f22371z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        int iM = m(R.fraction.page_edit_button_gap_fold_main, this.f22376c) / 2;
        this.w = iM;
        this.f22369x = m(R.fraction.page_edit_panel_height_ratio_fold_main, this.f22377d);
        this.f22370y = m(R.fraction.panel_side_margin_width_ratio_fold_main, this.f22376c) - iM;
        this.f22371z = m(R.fraction.page_edit_button_icon_spacing_fold_main, this.f22377d);
        this.A = m(R.fraction.page_edit_button_padding_top_ratio_fold_main, this.f22377d);
        this.B = m(R.fraction.page_edit_button_icon_size_fold_main, this.f22377d);
    }

    @Override // sb.f
    public final int d() {
        return this.w;
    }

    @Override // sb.f
    public final int e() {
        return this.B;
    }

    @Override // sb.f
    public final int f() {
        return this.f22371z;
    }

    @Override // sb.f
    public final int g() {
        return this.A;
    }

    @Override // sb.f
    public int j() {
        return this.f22369x;
    }

    @Override // sb.f
    public final int k() {
        return this.f22370y;
    }
}
