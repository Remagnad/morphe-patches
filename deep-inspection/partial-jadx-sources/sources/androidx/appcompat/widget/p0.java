package androidx.appcompat.widget;

import android.graphics.Typeface;
import android.widget.TextView;
import java.lang.ref.WeakReference;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class p0 extends gi.k {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final /* synthetic */ int f1213q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final /* synthetic */ int f1214r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ WeakReference f1215s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ v0 f1216t;

    public p0(v0 v0Var, int i6, int i10, WeakReference weakReference) {
        this.f1216t = v0Var;
        this.f1213q = i6;
        this.f1214r = i10;
        this.f1215s = weakReference;
    }

    @Override // gi.k
    public final void J(int i6) {
    }

    @Override // gi.k
    public final void K(Typeface typeface) {
        int i6 = this.f1213q;
        if (i6 != -1) {
            typeface = u0.a(typeface, i6, (this.f1214r & 2) != 0);
        }
        v0 v0Var = this.f1216t;
        if (v0Var.f1333m) {
            v0Var.f1332l = typeface;
            TextView textView = (TextView) this.f1215s.get();
            if (textView != null) {
                WeakHashMap weakHashMap = y0.y0.f25901a;
                if (y0.n0.b(textView)) {
                    textView.post(new q0(v0Var, textView, typeface, v0Var.f1330j));
                } else {
                    textView.setTypeface(typeface, v0Var.f1330j);
                }
            }
        }
    }
}
