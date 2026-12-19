package mi;

import android.content.Context;
import com.honeyspace.common.reflection.MultiWindowManagerReflection;
import gi.k;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public a f17883a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public c f17884b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public MultiWindowManagerReflection f17885c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public b f17886d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b f17887e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public b f17888f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public b f17889g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public d f17890h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ge.a f17891i = new ge.a(2);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ge.a f17892j = new ge.a(1);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ge.a f17893k = new ge.a(3);

    @Inject
    public e() {
    }

    public final d a(Context context) {
        k.m(context, "context");
        if (this.f17890h == null) {
            this.f17890h = new d(context);
        }
        d dVar = this.f17890h;
        k.j(dVar);
        return dVar;
    }

    public final MultiWindowManagerReflection b() {
        if (this.f17885c == null) {
            this.f17885c = new MultiWindowManagerReflection();
        }
        MultiWindowManagerReflection multiWindowManagerReflection = this.f17885c;
        k.j(multiWindowManagerReflection);
        return multiWindowManagerReflection;
    }

    public final ge.a c() {
        return this.f17892j;
    }

    public final ge.a d() {
        return this.f17891i;
    }

    public final ge.a e() {
        return this.f17893k;
    }
}
