package cb;

import android.content.Context;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f4427a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f4428b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f4429c;

    public i(Context context, int i6, int i10) {
        gi.k.m(context, "context");
        this.f4427a = context;
        this.f4428b = i6;
        this.f4429c = i10;
    }

    public abstract int A();

    public abstract int B();

    public abstract int C();

    public abstract int D();

    public abstract int E();

    public final int F(int i6, int i10) {
        return (int) this.f4427a.getResources().getFraction(i6, i10, 1);
    }

    public abstract int a();

    public abstract int b();

    public int c() {
        return 0;
    }

    public int d() {
        return 0;
    }

    public abstract int e();

    public abstract int f();

    public abstract int g();

    public abstract int h();

    public abstract int i();

    public abstract int j();

    public abstract int k();

    public abstract int l();

    public abstract int m();

    public abstract int n();

    public int o() {
        return 0;
    }

    public abstract int p();

    public abstract int q();

    public abstract int r();

    public abstract int s();

    public abstract int t();

    public abstract int u();

    public int v() {
        return 0;
    }

    public int w() {
        return 0;
    }

    public int x() {
        return 0;
    }

    public int y() {
        return 0;
    }

    public int z() {
        return 0;
    }
}
