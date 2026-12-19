package r0;

import android.graphics.Insets;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final c f21080e = new c(0, 0, 0, 0);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f21081a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f21082b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f21083c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f21084d;

    public c(int i6, int i10, int i11, int i12) {
        this.f21081a = i6;
        this.f21082b = i10;
        this.f21083c = i11;
        this.f21084d = i12;
    }

    public static c a(int i6, int i10, int i11, int i12) {
        return (i6 == 0 && i10 == 0 && i11 == 0 && i12 == 0) ? f21080e : new c(i6, i10, i11, i12);
    }

    public static c b(Insets insets) {
        return a(insets.left, insets.top, insets.right, insets.bottom);
    }

    public final Insets c() {
        return b.a(this.f21081a, this.f21082b, this.f21083c, this.f21084d);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || c.class != obj.getClass()) {
            return false;
        }
        c cVar = (c) obj;
        return this.f21084d == cVar.f21084d && this.f21081a == cVar.f21081a && this.f21083c == cVar.f21083c && this.f21082b == cVar.f21082b;
    }

    public final int hashCode() {
        return (((((this.f21081a * 31) + this.f21082b) * 31) + this.f21083c) * 31) + this.f21084d;
    }

    public final String toString() {
        return "Insets{left=" + this.f21081a + ", top=" + this.f21082b + ", right=" + this.f21083c + ", bottom=" + this.f21084d + '}';
    }
}
