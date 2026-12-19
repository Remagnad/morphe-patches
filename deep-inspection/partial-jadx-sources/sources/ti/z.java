package ti;

import androidx.appcompat.widget.b3;

/* JADX INFO: loaded from: classes2.dex */
public final class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f23227a = 0;

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof z) && this.f23227a == ((z) obj).f23227a;
    }

    public final int hashCode() {
        return Integer.hashCode(this.f23227a);
    }

    public final String toString() {
        return b3.d("IntCounter(value=", this.f23227a, ")");
    }
}
