package k3;

import android.content.Context;
import f3.i0;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f16046a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f16047b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public i0 f16048c;

    public c(Context context) {
        k.m(context, "context");
        this.f16046a = context;
    }

    public final d a() {
        i0 i0Var = this.f16048c;
        if (i0Var != null) {
            return new d(this.f16046a, this.f16047b, i0Var);
        }
        throw new IllegalArgumentException("Must set a callback to create the configuration.".toString());
    }
}
