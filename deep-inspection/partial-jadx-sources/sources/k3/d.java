package k3;

import android.content.Context;
import f3.i0;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f16049a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f16050b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i0 f16051c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f16052d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f16053e;

    public d(Context context, String str, i0 i0Var) {
        k.m(context, "context");
        this.f16049a = context;
        this.f16050b = str;
        this.f16051c = i0Var;
        this.f16052d = false;
        this.f16053e = false;
    }

    public static final c a(Context context) {
        k.m(context, "context");
        return new c(context);
    }
}
