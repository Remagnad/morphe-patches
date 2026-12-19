package t6;

import android.content.Context;
import android.graphics.Typeface;
import android.text.TextPaint;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class d extends s {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Context f22782l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ TextPaint f22783m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ s f22784n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ e f22785o;

    public d(e eVar, Context context, TextPaint textPaint, s sVar) {
        this.f22785o = eVar;
        this.f22782l = context;
        this.f22783m = textPaint;
        this.f22784n = sVar;
    }

    @Override // xn.s
    public final void T(int i6) {
        this.f22784n.T(i6);
    }

    @Override // xn.s
    public final void U(Typeface typeface, boolean z2) {
        this.f22785o.g(this.f22782l, this.f22783m, typeface);
        this.f22784n.U(typeface, z2);
    }
}
