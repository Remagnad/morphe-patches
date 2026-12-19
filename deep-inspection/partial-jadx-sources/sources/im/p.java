package im;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class p {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final p f14637b = new p((byte) 0);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte f14638a;

    public p(byte b3) {
        this.f14638a = b3;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        return (obj instanceof p) && this.f14638a == ((p) obj).f14638a;
    }

    public final int hashCode() {
        return Arrays.hashCode(new byte[]{this.f14638a});
    }

    public final String toString() {
        return com.honeyspace.ui.common.parser.a.n(new StringBuilder("TraceOptions{sampled="), (this.f14638a & 1) != 0, "}");
    }
}
