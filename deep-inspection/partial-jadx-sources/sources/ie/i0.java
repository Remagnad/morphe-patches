package ie;

import android.content.Context;
import android.util.DisplayMetrics;

/* JADX INFO: loaded from: classes2.dex */
public final class i0 extends androidx.recyclerview.widget.u0 {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ int f14379q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ j0 f14380r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i0(int i6, j0 j0Var, Context context) {
        super(context);
        this.f14379q = i6;
        this.f14380r = j0Var;
    }

    @Override // androidx.recyclerview.widget.u0
    public final float d(DisplayMetrics displayMetrics) {
        gi.k.m(displayMetrics, "displayMetrics");
        return (25.0f / displayMetrics.densityDpi) / Math.min(Math.abs(this.f14379q - this.f14380r.getCurrentAdapterPosition()) / 2, 6);
    }
}
