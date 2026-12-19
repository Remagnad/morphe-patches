package d4;

import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class t extends e {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f8334i;

    public t(fe.g gVar, Object obj) {
        super(Collections.emptyList());
        k(gVar);
        this.f8334i = obj;
    }

    @Override // d4.e
    public final float c() {
        return 1.0f;
    }

    @Override // d4.e
    public final Object f() {
        fe.g gVar = this.f8288e;
        Object obj = this.f8334i;
        float f10 = this.f8287d;
        return gVar.f(0.0f, 0.0f, obj, obj, f10, f10, f10);
    }

    @Override // d4.e
    public final Object g(n4.a aVar, float f10) {
        return f();
    }

    @Override // d4.e
    public final void i() {
        if (this.f8288e != null) {
            super.i();
        }
    }

    @Override // d4.e
    public final void j(float f10) {
        this.f8287d = f10;
    }
}
