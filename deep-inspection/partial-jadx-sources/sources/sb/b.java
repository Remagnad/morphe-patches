package sb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends f {
    public final int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int f22366x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f22367y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final mm.j f22368z;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        this.w = m(R.fraction.panel_side_margin_width_ratio_fold_front, this.f22376c) - this.f22382i;
        this.f22366x = m(R.fraction.page_edit_button_icon_spacing_fold_front, this.f22377d);
        this.f22367y = m(R.fraction.page_edit_button_padding_top_ratio_fold_front, this.f22377d);
        this.f22368z = k.G(new r9.b(18, this));
    }

    @Override // sb.f
    public final int e() {
        return ((Number) this.f22368z.getValue()).intValue();
    }

    @Override // sb.f
    public final int f() {
        return this.f22366x;
    }

    @Override // sb.f
    public final int g() {
        return this.f22367y;
    }

    @Override // sb.f
    public final int k() {
        return this.w;
    }
}
