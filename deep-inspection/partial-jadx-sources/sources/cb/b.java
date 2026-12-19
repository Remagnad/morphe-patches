package cb;

import android.content.Context;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends d {
    public final int D;
    public final int E;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(Context context, int i6, int i10, boolean z2) {
        super(i6, context, i10, 0);
        gi.k.m(context, "context");
        this.D = F(R.fraction.icon_tray_horizontal_padding_fold_main_large, i6);
        this.E = z2 ? F(R.fraction.icon_horizontal_padding_expand_large_fold_main, i6) : F(R.fraction.icon_horizontal_padding_large_fold_main, i6);
    }

    @Override // cb.d, cb.i
    public final int e() {
        return this.E;
    }

    @Override // cb.d, cb.i
    public final int g() {
        return this.D;
    }
}
