package androidx.datastore.preferences.protobuf;

import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public final class r1 extends t1 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f1845b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ r1(Unsafe unsafe, int i6) {
        super(unsafe);
        this.f1845b = i6;
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final boolean c(Object obj, long j10) {
        switch (this.f1845b) {
            case 0:
                if (u1.f1882h) {
                    if (u1.h(obj, j10) != 0) {
                        return true;
                    }
                } else if (u1.i(obj, j10) != 0) {
                    return true;
                }
                return false;
            default:
                if (u1.f1882h) {
                    if (u1.h(obj, j10) != 0) {
                        return true;
                    }
                } else if (u1.i(obj, j10) != 0) {
                    return true;
                }
                return false;
        }
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final byte d(Object obj, long j10) {
        switch (this.f1845b) {
            case 0:
                return u1.f1882h ? u1.h(obj, j10) : u1.i(obj, j10);
            default:
                return u1.f1882h ? u1.h(obj, j10) : u1.i(obj, j10);
        }
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final double e(Object obj, long j10) {
        switch (this.f1845b) {
            case 0:
                break;
            default:
                break;
        }
        return Double.longBitsToDouble(h(obj, j10));
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final float f(Object obj, long j10) {
        switch (this.f1845b) {
            case 0:
                break;
            default:
                break;
        }
        return Float.intBitsToFloat(g(obj, j10));
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final void k(Object obj, long j10, boolean z2) {
        switch (this.f1845b) {
            case 0:
                if (!u1.f1882h) {
                    u1.r(obj, j10, z2 ? (byte) 1 : (byte) 0);
                } else {
                    u1.q(obj, j10, z2 ? (byte) 1 : (byte) 0);
                }
                break;
            default:
                if (!u1.f1882h) {
                    u1.r(obj, j10, z2 ? (byte) 1 : (byte) 0);
                } else {
                    u1.q(obj, j10, z2 ? (byte) 1 : (byte) 0);
                }
                break;
        }
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final void l(Object obj, long j10, byte b3) {
        switch (this.f1845b) {
            case 0:
                if (!u1.f1882h) {
                    u1.r(obj, j10, b3);
                } else {
                    u1.q(obj, j10, b3);
                }
                break;
            default:
                if (!u1.f1882h) {
                    u1.r(obj, j10, b3);
                } else {
                    u1.q(obj, j10, b3);
                }
                break;
        }
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final void m(Object obj, long j10, double d3) {
        switch (this.f1845b) {
            case 0:
                p(obj, j10, Double.doubleToLongBits(d3));
                break;
            default:
                p(obj, j10, Double.doubleToLongBits(d3));
                break;
        }
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final void n(Object obj, long j10, float f10) {
        switch (this.f1845b) {
            case 0:
                o(Float.floatToIntBits(f10), j10, obj);
                break;
            default:
                o(Float.floatToIntBits(f10), j10, obj);
                break;
        }
    }
}
