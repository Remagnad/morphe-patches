package f3;

import java.util.Iterator;
import java.util.Map;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
public final class l0 implements k3.h, k3.g {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final TreeMap f10247o = new TreeMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f10248e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public volatile String f10249h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final long[] f10250i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final double[] f10251j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String[] f10252k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final byte[][] f10253l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int[] f10254m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f10255n;

    public l0(int i6) {
        this.f10248e = i6;
        int i10 = i6 + 1;
        this.f10254m = new int[i10];
        this.f10250i = new long[i10];
        this.f10251j = new double[i10];
        this.f10252k = new String[i10];
        this.f10253l = new byte[i10][];
    }

    public static final l0 Y(int i6, String str) {
        TreeMap treeMap = f10247o;
        synchronized (treeMap) {
            Map.Entry entryCeilingEntry = treeMap.ceilingEntry(Integer.valueOf(i6));
            if (entryCeilingEntry == null) {
                l0 l0Var = new l0(i6);
                l0Var.f10249h = str;
                l0Var.f10255n = i6;
                return l0Var;
            }
            treeMap.remove(entryCeilingEntry.getKey());
            l0 l0Var2 = (l0) entryCeilingEntry.getValue();
            l0Var2.f10249h = str;
            l0Var2.f10255n = i6;
            return l0Var2;
        }
    }

    @Override // k3.g
    public final void B(int i6, byte[] bArr) {
        this.f10254m[i6] = 5;
        this.f10253l[i6] = bArr;
    }

    @Override // k3.g
    public final void L(int i6) {
        this.f10254m[i6] = 1;
    }

    @Override // k3.h
    public final String N() {
        String str = this.f10249h;
        if (str != null) {
            return str;
        }
        throw new IllegalStateException("Required value was null.".toString());
    }

    @Override // k3.h
    public final void U(a0 a0Var) {
        int i6 = this.f10255n;
        if (1 > i6) {
            return;
        }
        int i10 = 1;
        while (true) {
            int i11 = this.f10254m[i10];
            if (i11 == 1) {
                a0Var.L(i10);
            } else if (i11 == 2) {
                a0Var.x(i10, this.f10250i[i10]);
            } else if (i11 == 3) {
                a0Var.p(i10, this.f10251j[i10]);
            } else if (i11 == 4) {
                String str = this.f10252k[i10];
                if (str == null) {
                    throw new IllegalArgumentException("Required value was null.".toString());
                }
                a0Var.i(i10, str);
            } else if (i11 == 5) {
                byte[] bArr = this.f10253l[i10];
                if (bArr == null) {
                    throw new IllegalArgumentException("Required value was null.".toString());
                }
                a0Var.B(i10, bArr);
            }
            if (i10 == i6) {
                return;
            } else {
                i10++;
            }
        }
    }

    public final void Z() {
        TreeMap treeMap = f10247o;
        synchronized (treeMap) {
            treeMap.put(Integer.valueOf(this.f10248e), this);
            if (treeMap.size() > 15) {
                int size = treeMap.size() - 10;
                Iterator it = treeMap.descendingKeySet().iterator();
                gi.k.l(it, "queryPool.descendingKeySet().iterator()");
                while (true) {
                    int i6 = size - 1;
                    if (size <= 0) {
                        break;
                    }
                    it.next();
                    it.remove();
                    size = i6;
                }
            }
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
    }

    @Override // k3.g
    public final void i(int i6, String str) {
        gi.k.m(str, "value");
        this.f10254m[i6] = 4;
        this.f10252k[i6] = str;
    }

    @Override // k3.g
    public final void p(int i6, double d3) {
        this.f10254m[i6] = 3;
        this.f10251j[i6] = d3;
    }

    @Override // k3.g
    public final void x(int i6, long j10) {
        this.f10254m[i6] = 2;
        this.f10250i[i6] = j10;
    }
}
