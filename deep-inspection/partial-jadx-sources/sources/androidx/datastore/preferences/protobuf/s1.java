package androidx.datastore.preferences.protobuf;

import sun.misc.Unsafe;

/* JADX INFO: loaded from: classes.dex */
public final class s1 extends t1 {
    public s1(Unsafe unsafe) {
        super(unsafe);
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final boolean c(Object obj, long j10) {
        return this.f1853a.getBoolean(obj, j10);
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final byte d(Object obj, long j10) {
        return this.f1853a.getByte(obj, j10);
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final double e(Object obj, long j10) {
        return this.f1853a.getDouble(obj, j10);
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final float f(Object obj, long j10) {
        return this.f1853a.getFloat(obj, j10);
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final void k(Object obj, long j10, boolean z2) {
        this.f1853a.putBoolean(obj, j10, z2);
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final void l(Object obj, long j10, byte b3) {
        this.f1853a.putByte(obj, j10, b3);
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final void m(Object obj, long j10, double d3) {
        this.f1853a.putDouble(obj, j10, d3);
    }

    @Override // androidx.datastore.preferences.protobuf.t1
    public final void n(Object obj, long j10, float f10) {
        this.f1853a.putFloat(obj, j10, f10);
    }
}
