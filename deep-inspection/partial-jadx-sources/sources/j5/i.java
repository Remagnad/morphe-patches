package j5;

import java.io.Closeable;

/* JADX INFO: loaded from: classes.dex */
public abstract class i implements Closeable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f14835e;

    public i(int i6) {
        this.f14835e = i6;
    }

    public abstract f N();

    public abstract double U();

    public abstract int Y();

    public abstract String Z();

    public final boolean a0(h hVar) {
        return (this.f14835e & hVar.f14834h) != 0;
    }

    public abstract l b0();
}
