package mc;

import android.content.Context;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f17733a;

    public b(Context context) {
        k.m(context, "context");
        this.f17733a = context;
    }

    public final int a(int i6) {
        return this.f17733a.getResources().getDimensionPixelSize(i6);
    }

    public final int b(int i6, int i10) {
        return (int) this.f17733a.getResources().getFraction(i6, i10, 1);
    }
}
