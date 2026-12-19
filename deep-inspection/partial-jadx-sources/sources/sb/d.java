package sb;

import android.content.Context;
import com.honeyspace.common.ui.window.WindowBounds;
import com.sec.android.app.launcher.R;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends c {
    public final int C;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(Context context, WindowBounds windowBounds) {
        super(context, windowBounds);
        k.m(context, "context");
        k.m(windowBounds, "windowBounds");
        this.C = m(R.fraction.page_edit_panel_height_ratio_fold_sync, this.f22377d);
    }

    @Override // sb.c, sb.f
    public final int j() {
        return this.C;
    }
}
