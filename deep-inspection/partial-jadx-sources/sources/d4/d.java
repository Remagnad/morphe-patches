package d4;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class d implements b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f8282e = -1.0f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f8283h;

    public d(List list) {
        this.f8283h = (n4.a) list.get(0);
    }

    @Override // d4.b
    public final boolean e(float f10) {
        if (this.f8282e == f10) {
            return true;
        }
        this.f8282e = f10;
        return false;
    }

    @Override // d4.b
    public final n4.a f() {
        return (n4.a) this.f8283h;
    }

    @Override // d4.b
    public final boolean g(float f10) {
        return !((n4.a) this.f8283h).c();
    }

    @Override // d4.b
    public final float getEndProgress() {
        return ((n4.a) this.f8283h).a();
    }

    @Override // d4.b
    public final boolean isEmpty() {
        return false;
    }

    @Override // d4.b
    public final float j() {
        return ((n4.a) this.f8283h).b();
    }
}
