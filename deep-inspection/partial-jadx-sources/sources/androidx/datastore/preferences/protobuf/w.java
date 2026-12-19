package androidx.datastore.preferences.protobuf;

/* JADX INFO: loaded from: classes.dex */
public abstract class w extends a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final z f1888e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public z f1889h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f1890i = false;

    public w(z zVar) {
        this.f1888e = zVar;
        this.f1889h = (z) zVar.d(y.NEW_MUTABLE_INSTANCE);
    }

    public static void d(z zVar, z zVar2) {
        z0 z0Var = z0.f1901c;
        z0Var.getClass();
        z0Var.a(zVar.getClass()).c(zVar, zVar2);
    }

    public final z a() {
        z zVarB = b();
        if (zVarB.g()) {
            return zVarB;
        }
        throw new k1();
    }

    public final z b() {
        if (this.f1890i) {
            return this.f1889h;
        }
        z zVar = this.f1889h;
        zVar.getClass();
        z0 z0Var = z0.f1901c;
        z0Var.getClass();
        z0Var.a(zVar.getClass()).d(zVar);
        this.f1890i = true;
        return this.f1889h;
    }

    public final void c() {
        if (this.f1890i) {
            z zVar = (z) this.f1889h.d(y.NEW_MUTABLE_INSTANCE);
            d(zVar, this.f1889h);
            this.f1889h = zVar;
            this.f1890i = false;
        }
    }

    public final Object clone() {
        w wVar = (w) this.f1888e.d(y.NEW_BUILDER);
        z zVarB = b();
        wVar.c();
        d(wVar.f1889h, zVarB);
        return wVar;
    }
}
