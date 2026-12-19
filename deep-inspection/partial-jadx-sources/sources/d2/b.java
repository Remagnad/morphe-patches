package d2;

import android.content.Context;
import gi.k;
import i2.d;
import k2.f;
import mm.j;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f f8272a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d f8273b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final j f8274c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final j f8275d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f8276e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final j f8277f;

    public b(Context context) {
        k.m(context, "context");
        this.f8272a = new f(context);
        this.f8273b = new d(context);
        this.f8274c = k.G(new a(this, 1));
        this.f8275d = k.G(q.a.A);
        this.f8276e = k.G(new a(this, 0));
        this.f8277f = k.G(new a(this, 2));
    }

    public final q2.b a() {
        return (q2.b) this.f8277f.getValue();
    }
}
