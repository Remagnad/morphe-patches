package androidx.datastore.preferences.protobuf;

import java.util.Arrays;
import java.util.List;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes.dex */
public abstract class e1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Class f1772a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final m1 f1773b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final m1 f1774c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final m1 f1775d;

    static {
        Class<?> cls;
        try {
            cls = Class.forName("androidx.datastore.preferences.protobuf.GeneratedMessageV3");
        } catch (Throwable unused) {
            cls = null;
        }
        f1772a = cls;
        f1773b = A(false);
        f1774c = A(true);
        f1775d = new m1();
    }

    public static m1 A(boolean z2) {
        Class<?> cls;
        try {
            cls = Class.forName("androidx.datastore.preferences.protobuf.UnknownFieldSetSchema");
        } catch (Throwable unused) {
            cls = null;
        }
        if (cls == null) {
            return null;
        }
        try {
            return (m1) cls.getConstructor(Boolean.TYPE).newInstance(Boolean.valueOf(z2));
        } catch (Throwable unused2) {
            return null;
        }
    }

    public static void B(m1 m1Var, Object obj, Object obj2) {
        m1Var.getClass();
        z zVar = (z) obj;
        l1 l1Var = zVar.unknownFields;
        l1 l1Var2 = ((z) obj2).unknownFields;
        if (!l1Var2.equals(l1.f1816f)) {
            int i6 = l1Var.f1817a + l1Var2.f1817a;
            int[] iArrCopyOf = Arrays.copyOf(l1Var.f1818b, i6);
            System.arraycopy(l1Var2.f1818b, 0, iArrCopyOf, l1Var.f1817a, l1Var2.f1817a);
            Object[] objArrCopyOf = Arrays.copyOf(l1Var.f1819c, i6);
            System.arraycopy(l1Var2.f1819c, 0, objArrCopyOf, l1Var.f1817a, l1Var2.f1817a);
            l1Var = new l1(i6, iArrCopyOf, objArrCopyOf, true);
        }
        zVar.unknownFields = l1Var;
    }

    public static boolean C(Object obj, Object obj2) {
        return obj == obj2 || (obj != null && obj.equals(obj2));
    }

    public static void D(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                ((o) cVar.f14778h).G(i6, ((Boolean) list.get(i10)).booleanValue());
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int i11 = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            ((Boolean) list.get(i12)).booleanValue();
            Logger logger = o.f1832d;
            i11++;
        }
        ((o) cVar.f14778h).W(i11);
        while (i10 < list.size()) {
            ((o) cVar.f14778h).F(((Boolean) list.get(i10)).booleanValue() ? (byte) 1 : (byte) 0);
            i10++;
        }
    }

    public static void E(int i6, List list, j4.c cVar) {
        if (list == null || list.isEmpty()) {
            return;
        }
        cVar.getClass();
        for (int i10 = 0; i10 < list.size(); i10++) {
            ((o) cVar.f14778h).I(i6, (h) list.get(i10));
        }
    }

    public static void F(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                o oVar = (o) cVar.f14778h;
                double dDoubleValue = ((Double) list.get(i10)).doubleValue();
                oVar.getClass();
                oVar.M(i6, Double.doubleToRawLongBits(dDoubleValue));
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int i11 = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            ((Double) list.get(i12)).doubleValue();
            Logger logger = o.f1832d;
            i11 += 8;
        }
        ((o) cVar.f14778h).W(i11);
        while (i10 < list.size()) {
            o oVar2 = (o) cVar.f14778h;
            double dDoubleValue2 = ((Double) list.get(i10)).doubleValue();
            oVar2.getClass();
            oVar2.N(Double.doubleToRawLongBits(dDoubleValue2));
            i10++;
        }
    }

    public static void G(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                ((o) cVar.f14778h).O(i6, ((Integer) list.get(i10)).intValue());
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int iR = 0;
        for (int i11 = 0; i11 < list.size(); i11++) {
            iR += o.r(((Integer) list.get(i11)).intValue());
        }
        ((o) cVar.f14778h).W(iR);
        while (i10 < list.size()) {
            ((o) cVar.f14778h).P(((Integer) list.get(i10)).intValue());
            i10++;
        }
    }

    public static void H(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                ((o) cVar.f14778h).K(i6, ((Integer) list.get(i10)).intValue());
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int i11 = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            ((Integer) list.get(i12)).intValue();
            Logger logger = o.f1832d;
            i11 += 4;
        }
        ((o) cVar.f14778h).W(i11);
        while (i10 < list.size()) {
            ((o) cVar.f14778h).L(((Integer) list.get(i10)).intValue());
            i10++;
        }
    }

    public static void I(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                ((o) cVar.f14778h).M(i6, ((Long) list.get(i10)).longValue());
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int i11 = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            ((Long) list.get(i12)).longValue();
            Logger logger = o.f1832d;
            i11 += 8;
        }
        ((o) cVar.f14778h).W(i11);
        while (i10 < list.size()) {
            ((o) cVar.f14778h).N(((Long) list.get(i10)).longValue());
            i10++;
        }
    }

    public static void J(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                o oVar = (o) cVar.f14778h;
                float fFloatValue = ((Float) list.get(i10)).floatValue();
                oVar.getClass();
                oVar.K(i6, Float.floatToRawIntBits(fFloatValue));
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int i11 = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            ((Float) list.get(i12)).floatValue();
            Logger logger = o.f1832d;
            i11 += 4;
        }
        ((o) cVar.f14778h).W(i11);
        while (i10 < list.size()) {
            o oVar2 = (o) cVar.f14778h;
            float fFloatValue2 = ((Float) list.get(i10)).floatValue();
            oVar2.getClass();
            oVar2.L(Float.floatToRawIntBits(fFloatValue2));
            i10++;
        }
    }

    public static void K(int i6, List list, j4.c cVar, d1 d1Var) {
        if (list == null || list.isEmpty()) {
            return;
        }
        cVar.getClass();
        for (int i10 = 0; i10 < list.size(); i10++) {
            cVar.t(i6, d1Var, list.get(i10));
        }
    }

    public static void L(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                ((o) cVar.f14778h).O(i6, ((Integer) list.get(i10)).intValue());
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int iR = 0;
        for (int i11 = 0; i11 < list.size(); i11++) {
            iR += o.r(((Integer) list.get(i11)).intValue());
        }
        ((o) cVar.f14778h).W(iR);
        while (i10 < list.size()) {
            ((o) cVar.f14778h).P(((Integer) list.get(i10)).intValue());
            i10++;
        }
    }

    public static void M(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                ((o) cVar.f14778h).X(i6, ((Long) list.get(i10)).longValue());
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int iD = 0;
        for (int i11 = 0; i11 < list.size(); i11++) {
            iD += o.D(((Long) list.get(i11)).longValue());
        }
        ((o) cVar.f14778h).W(iD);
        while (i10 < list.size()) {
            ((o) cVar.f14778h).Y(((Long) list.get(i10)).longValue());
            i10++;
        }
    }

    public static void N(int i6, List list, j4.c cVar, d1 d1Var) {
        if (list == null || list.isEmpty()) {
            return;
        }
        cVar.getClass();
        for (int i10 = 0; i10 < list.size(); i10++) {
            cVar.w(i6, d1Var, list.get(i10));
        }
    }

    public static void O(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                ((o) cVar.f14778h).K(i6, ((Integer) list.get(i10)).intValue());
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int i11 = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            ((Integer) list.get(i12)).intValue();
            Logger logger = o.f1832d;
            i11 += 4;
        }
        ((o) cVar.f14778h).W(i11);
        while (i10 < list.size()) {
            ((o) cVar.f14778h).L(((Integer) list.get(i10)).intValue());
            i10++;
        }
    }

    public static void P(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                ((o) cVar.f14778h).M(i6, ((Long) list.get(i10)).longValue());
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int i11 = 0;
        for (int i12 = 0; i12 < list.size(); i12++) {
            ((Long) list.get(i12)).longValue();
            Logger logger = o.f1832d;
            i11 += 8;
        }
        ((o) cVar.f14778h).W(i11);
        while (i10 < list.size()) {
            ((o) cVar.f14778h).N(((Long) list.get(i10)).longValue());
            i10++;
        }
    }

    public static void Q(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                o oVar = (o) cVar.f14778h;
                int iIntValue = ((Integer) list.get(i10)).intValue();
                oVar.V(i6, (iIntValue >> 31) ^ (iIntValue << 1));
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int iB = 0;
        for (int i11 = 0; i11 < list.size(); i11++) {
            int iIntValue2 = ((Integer) list.get(i11)).intValue();
            iB += o.B((iIntValue2 >> 31) ^ (iIntValue2 << 1));
        }
        ((o) cVar.f14778h).W(iB);
        while (i10 < list.size()) {
            o oVar2 = (o) cVar.f14778h;
            int iIntValue3 = ((Integer) list.get(i10)).intValue();
            oVar2.W((iIntValue3 >> 31) ^ (iIntValue3 << 1));
            i10++;
        }
    }

    public static void R(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                o oVar = (o) cVar.f14778h;
                long jLongValue = ((Long) list.get(i10)).longValue();
                oVar.X(i6, (jLongValue >> 63) ^ (jLongValue << 1));
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int iD = 0;
        for (int i11 = 0; i11 < list.size(); i11++) {
            long jLongValue2 = ((Long) list.get(i11)).longValue();
            iD += o.D((jLongValue2 >> 63) ^ (jLongValue2 << 1));
        }
        ((o) cVar.f14778h).W(iD);
        while (i10 < list.size()) {
            o oVar2 = (o) cVar.f14778h;
            long jLongValue3 = ((Long) list.get(i10)).longValue();
            oVar2.Y((jLongValue3 >> 63) ^ (jLongValue3 << 1));
            i10++;
        }
    }

    public static void S(int i6, List list, j4.c cVar) {
        if (list == null || list.isEmpty()) {
            return;
        }
        cVar.getClass();
        int i10 = 0;
        if (!(list instanceof g0)) {
            while (i10 < list.size()) {
                ((o) cVar.f14778h).S(i6, (String) list.get(i10));
                i10++;
            }
            return;
        }
        g0 g0Var = (g0) list;
        while (i10 < list.size()) {
            Object objR = g0Var.r(i10);
            if (objR instanceof String) {
                ((o) cVar.f14778h).S(i6, (String) objR);
            } else {
                ((o) cVar.f14778h).I(i6, (h) objR);
            }
            i10++;
        }
    }

    public static void T(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                ((o) cVar.f14778h).V(i6, ((Integer) list.get(i10)).intValue());
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int iB = 0;
        for (int i11 = 0; i11 < list.size(); i11++) {
            iB += o.B(((Integer) list.get(i11)).intValue());
        }
        ((o) cVar.f14778h).W(iB);
        while (i10 < list.size()) {
            ((o) cVar.f14778h).W(((Integer) list.get(i10)).intValue());
            i10++;
        }
    }

    public static void U(int i6, List list, j4.c cVar, boolean z2) {
        if (list == null || list.isEmpty()) {
            return;
        }
        int i10 = 0;
        if (!z2) {
            cVar.getClass();
            while (i10 < list.size()) {
                ((o) cVar.f14778h).X(i6, ((Long) list.get(i10)).longValue());
                i10++;
            }
            return;
        }
        ((o) cVar.f14778h).U(i6, 2);
        int iD = 0;
        for (int i11 = 0; i11 < list.size(); i11++) {
            iD += o.D(((Long) list.get(i11)).longValue());
        }
        ((o) cVar.f14778h).W(iD);
        while (i10 < list.size()) {
            ((o) cVar.f14778h).Y(((Long) list.get(i10)).longValue());
            i10++;
        }
    }

    public static int a(int i6, List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return o.i(i6) * size;
    }

    public static int b(List list) {
        return list.size();
    }

    public static int c(int i6, List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        int iZ = o.z(i6) * size;
        for (int i10 = 0; i10 < list.size(); i10++) {
            int size2 = ((h) list.get(i10)).size();
            iZ += o.B(size2) + size2;
        }
        return iZ;
    }

    public static int d(int i6, List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return (o.z(i6) * size) + e(list);
    }

    public static int e(List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        int iR = 0;
        for (int i6 = 0; i6 < size; i6++) {
            iR += o.r(((Integer) list.get(i6)).intValue());
        }
        return iR;
    }

    public static int f(int i6, List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return o.m(i6) * size;
    }

    public static int g(List list) {
        return list.size() * 4;
    }

    public static int h(int i6, List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return o.n(i6) * size;
    }

    public static int i(List list) {
        return list.size() * 8;
    }

    public static int j(int i6, List list, d1 d1Var) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        int iP = 0;
        for (int i10 = 0; i10 < size; i10++) {
            iP += o.p(i6, (b) list.get(i10), d1Var);
        }
        return iP;
    }

    public static int k(int i6, List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return (o.z(i6) * size) + l(list);
    }

    public static int l(List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        int iR = 0;
        for (int i6 = 0; i6 < size; i6++) {
            iR += o.r(((Integer) list.get(i6)).intValue());
        }
        return iR;
    }

    public static int m(int i6, List list) {
        if (list.size() == 0) {
            return 0;
        }
        return (o.z(i6) * list.size()) + n(list);
    }

    public static int n(List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        int iD = 0;
        for (int i6 = 0; i6 < size; i6++) {
            iD += o.D(((Long) list.get(i6)).longValue());
        }
        return iD;
    }

    public static int o(int i6, d1 d1Var, Object obj) {
        int iZ = o.z(i6);
        int iB = ((b) obj).b(d1Var);
        return o.B(iB) + iB + iZ;
    }

    public static int p(int i6, List list, d1 d1Var) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        int iZ = o.z(i6) * size;
        for (int i10 = 0; i10 < size; i10++) {
            int iB = ((b) list.get(i10)).b(d1Var);
            iZ += o.B(iB) + iB;
        }
        return iZ;
    }

    public static int q(int i6, List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return (o.z(i6) * size) + r(list);
    }

    public static int r(List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        int iB = 0;
        for (int i6 = 0; i6 < size; i6++) {
            int iIntValue = ((Integer) list.get(i6)).intValue();
            iB += o.B((iIntValue >> 31) ^ (iIntValue << 1));
        }
        return iB;
    }

    public static int s(int i6, List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return (o.z(i6) * size) + t(list);
    }

    public static int t(List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        int iD = 0;
        for (int i6 = 0; i6 < size; i6++) {
            long jLongValue = ((Long) list.get(i6)).longValue();
            iD += o.D((jLongValue >> 63) ^ (jLongValue << 1));
        }
        return iD;
    }

    public static int u(int i6, List list) {
        int iY;
        int iY2;
        int size = list.size();
        int i10 = 0;
        if (size == 0) {
            return 0;
        }
        int iZ = o.z(i6) * size;
        if (list instanceof g0) {
            g0 g0Var = (g0) list;
            while (i10 < size) {
                Object objR = g0Var.r(i10);
                if (objR instanceof h) {
                    int size2 = ((h) objR).size();
                    iY2 = o.B(size2) + size2;
                } else {
                    iY2 = o.y((String) objR);
                }
                iZ += iY2;
                i10++;
            }
        } else {
            while (i10 < size) {
                Object obj = list.get(i10);
                if (obj instanceof h) {
                    int size3 = ((h) obj).size();
                    iY = o.B(size3) + size3;
                } else {
                    iY = o.y((String) obj);
                }
                iZ += iY;
                i10++;
            }
        }
        return iZ;
    }

    public static int v(int i6, List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return (o.z(i6) * size) + w(list);
    }

    public static int w(List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        int iB = 0;
        for (int i6 = 0; i6 < size; i6++) {
            iB += o.B(((Integer) list.get(i6)).intValue());
        }
        return iB;
    }

    public static int x(int i6, List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        return (o.z(i6) * size) + y(list);
    }

    public static int y(List list) {
        int size = list.size();
        if (size == 0) {
            return 0;
        }
        int iD = 0;
        for (int i6 = 0; i6 < size; i6++) {
            iD += o.D(((Long) list.get(i6)).longValue());
        }
        return iD;
    }

    public static Object z(int i6, List list, Object obj, m1 m1Var) {
        return obj;
    }
}
