package lf;

import android.graphics.Point;

/* JADX INFO: loaded from: classes2.dex */
public final class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f17070a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f17071b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Point f17072c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f17073d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17074e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f17075f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f17076g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f17077h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Point f17078i;

    public x(int i6, int i10, Point point, int i11, int i12, int i13, int i14) {
        i6 = (i14 & 1) != 0 ? 0 : i6;
        i10 = (i14 & 2) != 0 ? 0 : i10;
        i11 = (i14 & 8) != 0 ? 1 : i11;
        i12 = (i14 & 16) != 0 ? 1 : i12;
        int i15 = (i14 & 32) != 0 ? i11 : 0;
        int i16 = (i14 & 64) != 0 ? i12 : 0;
        i13 = (i14 & 128) != 0 ? 0 : i13;
        gi.k.m(point, "targetCell");
        this.f17070a = i6;
        this.f17071b = i10;
        this.f17072c = point;
        this.f17073d = i11;
        this.f17074e = i12;
        this.f17075f = i15;
        this.f17076g = i16;
        this.f17077h = i13;
        this.f17078i = null;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof x)) {
            return false;
        }
        x xVar = (x) obj;
        return this.f17070a == xVar.f17070a && this.f17071b == xVar.f17071b && gi.k.d(this.f17072c, xVar.f17072c) && this.f17073d == xVar.f17073d && this.f17074e == xVar.f17074e && this.f17075f == xVar.f17075f && this.f17076g == xVar.f17076g && this.f17077h == xVar.f17077h && gi.k.d(this.f17078i, xVar.f17078i);
    }

    public final int hashCode() {
        int iE = i4.e.e(this.f17077h, i4.e.e(this.f17076g, i4.e.e(this.f17075f, i4.e.e(this.f17074e, i4.e.e(this.f17073d, (this.f17072c.hashCode() + i4.e.e(this.f17071b, Integer.hashCode(this.f17070a) * 31, 31)) * 31, 31), 31), 31), 31), 31);
        Point point = this.f17078i;
        return iE + (point == null ? 0 : point.hashCode());
    }

    public final String toString() {
        Point point = this.f17072c;
        int i6 = this.f17073d;
        int i10 = this.f17074e;
        int i11 = this.f17075f;
        int i12 = this.f17076g;
        Point point2 = this.f17078i;
        StringBuilder sb2 = new StringBuilder("ReorderInfo(pointX=");
        sb2.append(this.f17070a);
        sb2.append(", pointY=");
        sb2.append(this.f17071b);
        sb2.append(", targetCell=");
        sb2.append(point);
        sb2.append(", spanX=");
        i4.e.u(sb2, i6, ", spanY=", i10, ", minSpanX=");
        i4.e.u(sb2, i11, ", minSpanY=", i12, ", page=");
        sb2.append(this.f17077h);
        sb2.append(", diffPoint=");
        sb2.append(point2);
        sb2.append(")");
        return sb2.toString();
    }
}
