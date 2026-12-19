package q7;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public final class z extends x implements Serializable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f20795e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f20796h;

    public z(int i6, Object obj) {
        this.f20795e = obj;
        this.f20796h = i6;
        k9.c.i(i6, "count");
    }

    @Override // q7.x
    public final int a() {
        return this.f20796h;
    }

    @Override // q7.x
    public final Object b() {
        return this.f20795e;
    }
}
