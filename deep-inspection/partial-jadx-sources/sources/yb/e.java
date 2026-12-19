package yb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends d {
    public final int C;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        gi.k.m(context, "context");
        gi.k.m(windowBounds, "windowBounds");
        this.C = p(R.fraction.screen_grid_button_container_height_ratio_fold_sync, this.f26025c);
    }

    @Override // yb.d, yb.j, yb.f
    public final int h() {
        return this.C;
    }
}
