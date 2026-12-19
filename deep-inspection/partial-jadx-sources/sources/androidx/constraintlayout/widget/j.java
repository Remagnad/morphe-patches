package androidx.constraintlayout.widget;

import android.view.ViewGroup;
import java.util.Arrays;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f1555a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f1556b = new m();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final l f1557c = new l();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final k f1558d = new k();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final n f1559e = new n();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public HashMap f1560f = new HashMap();

    public final void a(d dVar) {
        k kVar = this.f1558d;
        dVar.f1488e = kVar.f1575h;
        dVar.f1490f = kVar.f1577i;
        dVar.f1491g = kVar.f1579j;
        dVar.f1493h = kVar.f1581k;
        dVar.f1495i = kVar.f1583l;
        dVar.f1497j = kVar.f1585m;
        dVar.f1499k = kVar.f1587n;
        dVar.f1501l = kVar.f1589o;
        dVar.f1503m = kVar.f1591p;
        dVar.f1505n = kVar.f1592q;
        dVar.f1507o = kVar.f1593r;
        dVar.f1513s = kVar.f1594s;
        dVar.f1514t = kVar.f1595t;
        dVar.f1515u = kVar.f1596u;
        dVar.f1516v = kVar.f1597v;
        ((ViewGroup.MarginLayoutParams) dVar).leftMargin = kVar.F;
        ((ViewGroup.MarginLayoutParams) dVar).rightMargin = kVar.G;
        ((ViewGroup.MarginLayoutParams) dVar).topMargin = kVar.H;
        ((ViewGroup.MarginLayoutParams) dVar).bottomMargin = kVar.I;
        dVar.A = kVar.R;
        dVar.B = kVar.Q;
        dVar.f1517x = kVar.N;
        dVar.f1519z = kVar.P;
        dVar.E = kVar.w;
        dVar.F = kVar.f1598x;
        dVar.f1509p = kVar.f1600z;
        dVar.f1511q = kVar.A;
        dVar.f1512r = kVar.B;
        dVar.G = kVar.f1599y;
        dVar.T = kVar.C;
        dVar.U = kVar.D;
        dVar.I = kVar.T;
        dVar.H = kVar.U;
        dVar.K = kVar.W;
        dVar.J = kVar.V;
        dVar.W = kVar.f1584l0;
        dVar.X = kVar.f1586m0;
        dVar.L = kVar.X;
        dVar.M = kVar.Y;
        dVar.P = kVar.Z;
        dVar.Q = kVar.f1563a0;
        dVar.N = kVar.f1565b0;
        dVar.O = kVar.f1567c0;
        dVar.R = kVar.f1569d0;
        dVar.S = kVar.f1571e0;
        dVar.V = kVar.E;
        dVar.f1484c = kVar.f1572f;
        dVar.f1480a = kVar.f1568d;
        dVar.f1482b = kVar.f1570e;
        ((ViewGroup.MarginLayoutParams) dVar).width = kVar.f1564b;
        ((ViewGroup.MarginLayoutParams) dVar).height = kVar.f1566c;
        String str = kVar.f1582k0;
        if (str != null) {
            dVar.Y = str;
        }
        dVar.Z = kVar.f1590o0;
        dVar.setMarginStart(kVar.K);
        dVar.setMarginEnd(kVar.J);
        dVar.a();
    }

    public final Object clone() {
        j jVar = new j();
        k kVar = jVar.f1558d;
        kVar.getClass();
        k kVar2 = this.f1558d;
        kVar.f1562a = kVar2.f1562a;
        kVar.f1564b = kVar2.f1564b;
        kVar.f1566c = kVar2.f1566c;
        kVar.f1568d = kVar2.f1568d;
        kVar.f1570e = kVar2.f1570e;
        kVar.f1572f = kVar2.f1572f;
        kVar.f1573g = kVar2.f1573g;
        kVar.f1575h = kVar2.f1575h;
        kVar.f1577i = kVar2.f1577i;
        kVar.f1579j = kVar2.f1579j;
        kVar.f1581k = kVar2.f1581k;
        kVar.f1583l = kVar2.f1583l;
        kVar.f1585m = kVar2.f1585m;
        kVar.f1587n = kVar2.f1587n;
        kVar.f1589o = kVar2.f1589o;
        kVar.f1591p = kVar2.f1591p;
        kVar.f1592q = kVar2.f1592q;
        kVar.f1593r = kVar2.f1593r;
        kVar.f1594s = kVar2.f1594s;
        kVar.f1595t = kVar2.f1595t;
        kVar.f1596u = kVar2.f1596u;
        kVar.f1597v = kVar2.f1597v;
        kVar.w = kVar2.w;
        kVar.f1598x = kVar2.f1598x;
        kVar.f1599y = kVar2.f1599y;
        kVar.f1600z = kVar2.f1600z;
        kVar.A = kVar2.A;
        kVar.B = kVar2.B;
        kVar.C = kVar2.C;
        kVar.D = kVar2.D;
        kVar.E = kVar2.E;
        kVar.F = kVar2.F;
        kVar.G = kVar2.G;
        kVar.H = kVar2.H;
        kVar.I = kVar2.I;
        kVar.J = kVar2.J;
        kVar.K = kVar2.K;
        kVar.L = kVar2.L;
        kVar.M = kVar2.M;
        kVar.N = kVar2.N;
        kVar.O = kVar2.O;
        kVar.P = kVar2.P;
        kVar.Q = kVar2.Q;
        kVar.R = kVar2.R;
        kVar.S = kVar2.S;
        kVar.T = kVar2.T;
        kVar.U = kVar2.U;
        kVar.V = kVar2.V;
        kVar.W = kVar2.W;
        kVar.X = kVar2.X;
        kVar.Y = kVar2.Y;
        kVar.Z = kVar2.Z;
        kVar.f1563a0 = kVar2.f1563a0;
        kVar.f1565b0 = kVar2.f1565b0;
        kVar.f1567c0 = kVar2.f1567c0;
        kVar.f1569d0 = kVar2.f1569d0;
        kVar.f1571e0 = kVar2.f1571e0;
        kVar.f0 = kVar2.f0;
        kVar.f1574g0 = kVar2.f1574g0;
        kVar.f1576h0 = kVar2.f1576h0;
        kVar.f1582k0 = kVar2.f1582k0;
        int[] iArr = kVar2.f1578i0;
        if (iArr == null || kVar2.f1580j0 != null) {
            kVar.f1578i0 = null;
        } else {
            kVar.f1578i0 = Arrays.copyOf(iArr, iArr.length);
        }
        kVar.f1580j0 = kVar2.f1580j0;
        kVar.f1584l0 = kVar2.f1584l0;
        kVar.f1586m0 = kVar2.f1586m0;
        kVar.f1588n0 = kVar2.f1588n0;
        kVar.f1590o0 = kVar2.f1590o0;
        l lVar = jVar.f1557c;
        lVar.getClass();
        l lVar2 = this.f1557c;
        lVar2.getClass();
        lVar.f1602a = lVar2.f1602a;
        lVar.f1604c = lVar2.f1604c;
        lVar.f1606e = lVar2.f1606e;
        lVar.f1605d = lVar2.f1605d;
        m mVar = jVar.f1556b;
        mVar.getClass();
        m mVar2 = this.f1556b;
        mVar2.getClass();
        mVar.f1611a = mVar2.f1611a;
        mVar.f1613c = mVar2.f1613c;
        mVar.f1614d = mVar2.f1614d;
        mVar.f1612b = mVar2.f1612b;
        n nVar = jVar.f1559e;
        nVar.getClass();
        n nVar2 = this.f1559e;
        nVar2.getClass();
        nVar.f1616a = nVar2.f1616a;
        nVar.f1617b = nVar2.f1617b;
        nVar.f1618c = nVar2.f1618c;
        nVar.f1619d = nVar2.f1619d;
        nVar.f1620e = nVar2.f1620e;
        nVar.f1621f = nVar2.f1621f;
        nVar.f1622g = nVar2.f1622g;
        nVar.f1623h = nVar2.f1623h;
        nVar.f1624i = nVar2.f1624i;
        nVar.f1625j = nVar2.f1625j;
        nVar.f1626k = nVar2.f1626k;
        nVar.f1627l = nVar2.f1627l;
        nVar.f1628m = nVar2.f1628m;
        jVar.f1555a = this.f1555a;
        return jVar;
    }
}
