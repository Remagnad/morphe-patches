package cb;

import android.content.Context;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends d {
    public final int D;
    public final int E;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(Context context, int i6, int i10) {
        super(i6, context, i10, 1);
        gi.k.m(context, "context");
        this.D = F(R.fraction.icon_tray_width_fold_cover, i6);
        this.E = F(R.fraction.icon_tray_horizontal_padding_fold_cover, i6);
    }

    @Override // cb.d, cb.i
    public final int g() {
        return this.E;
    }

    @Override // cb.d, cb.i
    public final int k() {
        return this.D;
    }
}
