package androidx.recyclerview.widget;

import android.content.Context;
import android.util.DisplayMetrics;

/* JADX INFO: loaded from: classes.dex */
public final class g1 extends u0 {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ float f3234q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f3235r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g1(RecyclerView recyclerView, Context context, float f10) {
        super(context);
        this.f3235r = recyclerView;
        this.f3234q = f10;
    }

    @Override // androidx.recyclerview.widget.u0
    public final float d(DisplayMetrics displayMetrics) {
        return this.f3234q / this.f3235r.computeHorizontalScrollRange();
    }

    @Override // androidx.recyclerview.widget.u0
    public final int h() {
        return 1;
    }

    @Override // androidx.recyclerview.widget.u0
    public final int i() {
        return 1;
    }
}
