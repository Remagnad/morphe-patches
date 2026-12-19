package jn;

import com.android.systemui.flags.FlagManager;
import java.io.Serializable;

/* JADX INFO: loaded from: classes2.dex */
public final class v0 implements hn.g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f15846a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Serializable f15847b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f15848c;

    public v0(String str, hn.f fVar) {
        this.f15847b = str;
        this.f15848c = fVar;
    }

    @Override // hn.g
    public final String a() {
        switch (this.f15846a) {
            case 0:
                return (String) this.f15847b;
            default:
                return b().a();
        }
    }

    public final hn.g b() {
        return (hn.g) ((mm.d) this.f15847b).getValue();
    }

    @Override // hn.g
    public final boolean c() {
        return false;
    }

    @Override // hn.g
    public final int d(String str) {
        switch (this.f15846a) {
            case 0:
                gi.k.m(str, FlagManager.EXTRA_NAME);
                throw new IllegalStateException("Primitive descriptor does not have elements");
            default:
                gi.k.m(str, FlagManager.EXTRA_NAME);
                return b().d(str);
        }
    }

    @Override // hn.g
    public final hn.k e() {
        switch (this.f15846a) {
            case 0:
                return (hn.f) this.f15848c;
            default:
                return b().e();
        }
    }

    @Override // hn.g
    public final int f() {
        switch (this.f15846a) {
            case 0:
                return 0;
            default:
                return b().f();
        }
    }

    @Override // hn.g
    public final String g(int i6) {
        switch (this.f15846a) {
            case 0:
                throw new IllegalStateException("Primitive descriptor does not have elements");
            default:
                return b().g(i6);
        }
    }

    @Override // hn.g
    public final hn.g h(int i6) {
        switch (this.f15846a) {
            case 0:
                throw new IllegalStateException("Primitive descriptor does not have elements");
            default:
                return b().h(i6);
        }
    }

    public final String toString() {
        switch (this.f15846a) {
            case 0:
                return "PrimitiveDescriptor(" + a() + ')';
            default:
                return super.toString();
        }
    }

    public v0(pf.a1 a1Var) {
        this.f15848c = a1Var;
        this.f15847b = gi.k.G(a1Var);
    }
}
