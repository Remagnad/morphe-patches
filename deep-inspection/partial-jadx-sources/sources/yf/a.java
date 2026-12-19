package yf;

import android.content.Context;
import gi.k;
import ie.a1;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final oc.a f26112d = new oc.a();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static volatile a f26113e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f26114a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final j f26115b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final j f26116c;

    public a(Context context) {
        this.f26114a = context.getApplicationContext();
        k.G(new a1(context, 22));
        k.G(new a1(context, 18));
        k.G(new a1(context, 21));
        this.f26115b = k.G(new a1(context, 24));
        k.G(new a1(context, 20));
        this.f26116c = k.G(new a1(context, 19));
        k.G(new a1(context, 23));
        k.G(new gf.a(10, this));
    }
}
