package y0;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class g0 extends i0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25854e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g0(int i6, int i10) {
        super(i6, Boolean.class, 0, 28);
        this.f25854e = i10;
    }

    public final Boolean d(View view) {
        switch (this.f25854e) {
            case 0:
                return Boolean.valueOf(u0.d(view));
            default:
                return Boolean.valueOf(u0.c(view));
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g0(int i6, int i10, int i11, int i12) {
        super(i6, CharSequence.class, i10, i11);
        this.f25854e = i12;
    }
}
