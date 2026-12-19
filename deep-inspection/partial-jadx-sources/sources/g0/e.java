package g0;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.performance.BinderChecker;
import h0.l;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public class e {
    public int A;
    public float B;
    public final int[] C;
    public float D;
    public boolean E;
    public int F;
    public int G;
    public final d H;
    public final d I;
    public final d J;
    public final d K;
    public final d L;
    public final d M;
    public final d N;
    public final d O;
    public final d[] P;
    public final ArrayList Q;
    public final boolean[] R;
    public e S;
    public int T;
    public int U;
    public float V;
    public int W;
    public int X;
    public int Y;
    public int Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public int f11365a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public h0.c f11366b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public int f11367b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public h0.c f11368c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public float f11369c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public float f11371d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public Object f11373e0;
    public int f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public String f11376g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int f11378h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public int f11380i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String f11381j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final float[] f11382j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f11383k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final e[] f11384k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f11385l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final e[] f11386l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f11387m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public int f11388m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f11389n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public int f11390n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f11391o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public final int[] f11392o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f11393p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f11394q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f11395r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f11396s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int[] f11397t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f11398u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f11399v;
    public float w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f11400x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f11401y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public float f11402z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f11364a = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public h0.j f11370d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public l f11372e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean[] f11374f = {true, true};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f11375g = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f11377h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f11379i = -1;

    public e() {
        new HashMap();
        this.f11383k = false;
        this.f11385l = false;
        this.f11387m = false;
        this.f11389n = false;
        this.f11391o = -1;
        this.f11393p = -1;
        this.f11394q = 0;
        this.f11395r = 0;
        this.f11396s = 0;
        this.f11397t = new int[2];
        this.f11398u = 0;
        this.f11399v = 0;
        this.w = 1.0f;
        this.f11400x = 0;
        this.f11401y = 0;
        this.f11402z = 1.0f;
        this.A = -1;
        this.B = 1.0f;
        this.C = new int[]{Integer.MAX_VALUE, Integer.MAX_VALUE};
        this.D = 0.0f;
        this.E = false;
        this.F = 0;
        this.G = 0;
        d dVar = new d(this, c.LEFT);
        this.H = dVar;
        d dVar2 = new d(this, c.TOP);
        this.I = dVar2;
        d dVar3 = new d(this, c.RIGHT);
        this.J = dVar3;
        d dVar4 = new d(this, c.BOTTOM);
        this.K = dVar4;
        d dVar5 = new d(this, c.BASELINE);
        this.L = dVar5;
        d dVar6 = new d(this, c.CENTER_X);
        this.M = dVar6;
        d dVar7 = new d(this, c.CENTER_Y);
        this.N = dVar7;
        d dVar8 = new d(this, c.CENTER);
        this.O = dVar8;
        this.P = new d[]{dVar, dVar3, dVar2, dVar4, dVar5, dVar8};
        ArrayList arrayList = new ArrayList();
        this.Q = arrayList;
        this.R = new boolean[2];
        this.f11392o0 = new int[]{1, 1};
        this.S = null;
        this.T = 0;
        this.U = 0;
        this.V = 0.0f;
        this.W = -1;
        this.X = 0;
        this.Y = 0;
        this.Z = 0;
        this.f11369c0 = 0.5f;
        this.f11371d0 = 0.5f;
        this.f0 = 0;
        this.f11376g0 = null;
        this.f11378h0 = 0;
        this.f11380i0 = 0;
        this.f11382j0 = new float[]{-1.0f, -1.0f};
        this.f11384k0 = new e[]{null, null};
        this.f11386l0 = new e[]{null, null};
        this.f11388m0 = -1;
        this.f11390n0 = -1;
        arrayList.add(dVar);
        arrayList.add(dVar2);
        arrayList.add(dVar3);
        arrayList.add(dVar4);
        arrayList.add(dVar6);
        arrayList.add(dVar7);
        arrayList.add(dVar8);
        arrayList.add(dVar5);
    }

    public static void D(int i6, int i10, String str, StringBuilder sb2) {
        if (i6 == i10) {
            return;
        }
        com.honeyspace.ui.common.parser.a.x(sb2, str, " :   ", i6, ",\n");
    }

    public static void E(StringBuilder sb2, String str, float f10, float f11) {
        if (f10 == f11) {
            return;
        }
        sb2.append(str);
        sb2.append(" :   ");
        sb2.append(f10);
        sb2.append(",\n");
    }

    public static void m(StringBuilder sb2, String str, int i6, int i10, int i11, int i12, int i13, float f10) {
        sb2.append(str);
        sb2.append(" :  {\n");
        D(i6, 0, "      size", sb2);
        D(i10, 0, "      min", sb2);
        D(i11, Integer.MAX_VALUE, "      max", sb2);
        D(i12, 0, "      matchMin", sb2);
        D(i13, 0, "      matchDef", sb2);
        E(sb2, "      matchPercent", f10, 1.0f);
        sb2.append("    },\n");
    }

    public static void n(StringBuilder sb2, String str, d dVar) {
        if (dVar.f11360f == null) {
            return;
        }
        sb2.append("    ");
        sb2.append(str);
        sb2.append(" : [ '");
        sb2.append(dVar.f11360f);
        sb2.append("'");
        if (dVar.f11362h != Integer.MIN_VALUE || dVar.f11361g != 0) {
            sb2.append(",");
            sb2.append(dVar.f11361g);
            if (dVar.f11362h != Integer.MIN_VALUE) {
                sb2.append(",");
                sb2.append(dVar.f11362h);
                sb2.append(",");
            }
        }
        sb2.append(" ] ,\n");
    }

    public void A() {
        this.H.g();
        this.I.g();
        this.J.g();
        this.K.g();
        this.L.g();
        this.M.g();
        this.N.g();
        this.O.g();
        this.S = null;
        this.D = 0.0f;
        this.T = 0;
        this.U = 0;
        this.V = 0.0f;
        this.W = -1;
        this.X = 0;
        this.Y = 0;
        this.Z = 0;
        this.f11365a0 = 0;
        this.f11367b0 = 0;
        this.f11369c0 = 0.5f;
        this.f11371d0 = 0.5f;
        int[] iArr = this.f11392o0;
        iArr[0] = 1;
        iArr[1] = 1;
        this.f11373e0 = null;
        this.f0 = 0;
        this.f11378h0 = 0;
        this.f11380i0 = 0;
        float[] fArr = this.f11382j0;
        fArr[0] = -1.0f;
        fArr[1] = -1.0f;
        this.f11391o = -1;
        this.f11393p = -1;
        int[] iArr2 = this.C;
        iArr2[0] = Integer.MAX_VALUE;
        iArr2[1] = Integer.MAX_VALUE;
        this.f11395r = 0;
        this.f11396s = 0;
        this.w = 1.0f;
        this.f11402z = 1.0f;
        this.f11399v = Integer.MAX_VALUE;
        this.f11401y = Integer.MAX_VALUE;
        this.f11398u = 0;
        this.f11400x = 0;
        this.A = -1;
        this.B = 1.0f;
        boolean[] zArr = this.f11374f;
        zArr[0] = true;
        zArr[1] = true;
        boolean[] zArr2 = this.R;
        zArr2[0] = false;
        zArr2[1] = false;
        this.f11375g = true;
        int[] iArr3 = this.f11397t;
        iArr3[0] = 0;
        iArr3[1] = 0;
        this.f11377h = -1;
        this.f11379i = -1;
    }

    public final void B() {
        this.f11383k = false;
        this.f11385l = false;
        this.f11387m = false;
        this.f11389n = false;
        ArrayList arrayList = this.Q;
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            d dVar = (d) arrayList.get(i6);
            dVar.f11357c = false;
            dVar.f11356b = 0;
        }
    }

    public void C(h0 h0Var) {
        this.H.h();
        this.I.h();
        this.J.h();
        this.K.h();
        this.L.h();
        this.O.h();
        this.M.h();
        this.N.h();
    }

    public final void F(int i6, int i10) {
        if (this.f11383k) {
            return;
        }
        this.H.i(i6);
        this.J.i(i10);
        this.X = i6;
        this.T = i10 - i6;
        this.f11383k = true;
    }

    public final void G(int i6, int i10) {
        if (this.f11385l) {
            return;
        }
        this.I.i(i6);
        this.K.i(i10);
        this.Y = i6;
        this.U = i10 - i6;
        if (this.E) {
            this.L.i(i6 + this.Z);
        }
        this.f11385l = true;
    }

    public final void H(int i6) {
        this.U = i6;
        int i10 = this.f11367b0;
        if (i6 < i10) {
            this.U = i10;
        }
    }

    public final void I(int i6) {
        this.f11392o0[0] = i6;
    }

    public final void J(int i6) {
        this.f11392o0[1] = i6;
    }

    public final void K(int i6) {
        this.T = i6;
        int i10 = this.f11365a0;
        if (i6 < i10) {
            this.T = i10;
        }
    }

    public void L(boolean z2, boolean z3) {
        int i6;
        int i10;
        h0.j jVar = this.f11370d;
        boolean z9 = z2 & jVar.f12629g;
        l lVar = this.f11372e;
        boolean z10 = z3 & lVar.f12629g;
        int i11 = jVar.f12630h.f12605g;
        int i12 = lVar.f12630h.f12605g;
        int i13 = jVar.f12631i.f12605g;
        int i14 = lVar.f12631i.f12605g;
        int i15 = i14 - i12;
        if (i13 - i11 < 0 || i15 < 0 || i11 == Integer.MIN_VALUE || i11 == Integer.MAX_VALUE || i12 == Integer.MIN_VALUE || i12 == Integer.MAX_VALUE || i13 == Integer.MIN_VALUE || i13 == Integer.MAX_VALUE || i14 == Integer.MIN_VALUE || i14 == Integer.MAX_VALUE) {
            i13 = 0;
            i14 = 0;
            i11 = 0;
            i12 = 0;
        }
        int i16 = i13 - i11;
        int i17 = i14 - i12;
        if (z9) {
            this.X = i11;
        }
        if (z10) {
            this.Y = i12;
        }
        if (this.f0 == 8) {
            this.T = 0;
            this.U = 0;
            return;
        }
        int[] iArr = this.f11392o0;
        if (z9) {
            if (iArr[0] == 1 && i16 < (i10 = this.T)) {
                i16 = i10;
            }
            this.T = i16;
            int i18 = this.f11365a0;
            if (i16 < i18) {
                this.T = i18;
            }
        }
        if (z10) {
            if (iArr[1] == 1 && i17 < (i6 = this.U)) {
                i17 = i6;
            }
            this.U = i17;
            int i19 = this.f11367b0;
            if (i17 < i19) {
                this.U = i19;
            }
        }
    }

    public void M(e0.d dVar, boolean z2) {
        int i6;
        int i10;
        l lVar;
        h0.j jVar;
        dVar.getClass();
        int iN = e0.d.n(this.H);
        int iN2 = e0.d.n(this.I);
        int iN3 = e0.d.n(this.J);
        int iN4 = e0.d.n(this.K);
        if (z2 && (jVar = this.f11370d) != null) {
            h0.f fVar = jVar.f12630h;
            if (fVar.f12608j) {
                h0.f fVar2 = jVar.f12631i;
                if (fVar2.f12608j) {
                    iN = fVar.f12605g;
                    iN3 = fVar2.f12605g;
                }
            }
        }
        if (z2 && (lVar = this.f11372e) != null) {
            h0.f fVar3 = lVar.f12630h;
            if (fVar3.f12608j) {
                h0.f fVar4 = lVar.f12631i;
                if (fVar4.f12608j) {
                    iN2 = fVar3.f12605g;
                    iN4 = fVar4.f12605g;
                }
            }
        }
        int i11 = iN4 - iN2;
        if (iN3 - iN < 0 || i11 < 0 || iN == Integer.MIN_VALUE || iN == Integer.MAX_VALUE || iN2 == Integer.MIN_VALUE || iN2 == Integer.MAX_VALUE || iN3 == Integer.MIN_VALUE || iN3 == Integer.MAX_VALUE || iN4 == Integer.MIN_VALUE || iN4 == Integer.MAX_VALUE) {
            iN = 0;
            iN2 = 0;
            iN3 = 0;
            iN4 = 0;
        }
        int i12 = iN3 - iN;
        int i13 = iN4 - iN2;
        this.X = iN;
        this.Y = iN2;
        if (this.f0 == 8) {
            this.T = 0;
            this.U = 0;
            return;
        }
        int[] iArr = this.f11392o0;
        int i14 = iArr[0];
        if (i14 == 1 && i12 < (i10 = this.T)) {
            i12 = i10;
        }
        if (iArr[1] == 1 && i13 < (i6 = this.U)) {
            i13 = i6;
        }
        this.T = i12;
        this.U = i13;
        int i15 = this.f11367b0;
        if (i13 < i15) {
            this.U = i15;
        }
        int i16 = this.f11365a0;
        if (i12 < i16) {
            this.T = i16;
        }
        int i17 = this.f11399v;
        if (i17 > 0 && i14 == 3) {
            this.T = Math.min(this.T, i17);
        }
        int i18 = this.f11401y;
        if (i18 > 0 && iArr[1] == 3) {
            this.U = Math.min(this.U, i18);
        }
        int i19 = this.T;
        if (i12 != i19) {
            this.f11377h = i19;
        }
        int i20 = this.U;
        if (i13 != i20) {
            this.f11379i = i20;
        }
    }

    public final void a(f fVar, e0.d dVar, HashSet hashSet, int i6, boolean z2) {
        if (z2) {
            if (!hashSet.contains(this)) {
                return;
            }
            zn.a.h(fVar, dVar, this);
            hashSet.remove(this);
            b(dVar, fVar.S(64));
        }
        if (i6 == 0) {
            HashSet hashSet2 = this.H.f11355a;
            if (hashSet2 != null) {
                Iterator it = hashSet2.iterator();
                while (it.hasNext()) {
                    ((d) it.next()).f11358d.a(fVar, dVar, hashSet, i6, true);
                }
            }
            HashSet hashSet3 = this.J.f11355a;
            if (hashSet3 != null) {
                Iterator it2 = hashSet3.iterator();
                while (it2.hasNext()) {
                    ((d) it2.next()).f11358d.a(fVar, dVar, hashSet, i6, true);
                }
                return;
            }
            return;
        }
        HashSet hashSet4 = this.I.f11355a;
        if (hashSet4 != null) {
            Iterator it3 = hashSet4.iterator();
            while (it3.hasNext()) {
                ((d) it3.next()).f11358d.a(fVar, dVar, hashSet, i6, true);
            }
        }
        HashSet hashSet5 = this.K.f11355a;
        if (hashSet5 != null) {
            Iterator it4 = hashSet5.iterator();
            while (it4.hasNext()) {
                ((d) it4.next()).f11358d.a(fVar, dVar, hashSet, i6, true);
            }
        }
        HashSet hashSet6 = this.L.f11355a;
        if (hashSet6 != null) {
            Iterator it5 = hashSet6.iterator();
            while (it5.hasNext()) {
                ((d) it5.next()).f11358d.a(fVar, dVar, hashSet, i6, true);
            }
        }
    }

    /*  JADX ERROR: Type inference failed
        jadx.core.utils.exceptions.JadxOverflowException: Type inference error: updates count limit reached with updateSeq = 20011. Try increasing type updates limit count.
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        	at jadx.core.dex.visitors.typeinference.TypeInferenceVisitor.visit(TypeInferenceVisitor.java:79)
        */
    public void b(e0.d r62, boolean r63) {
        /*
            Method dump skipped, instruction units count: 2001
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: g0.e.b(e0.d, boolean):void");
    }

    public boolean c() {
        return this.f0 != 8;
    }

    /* JADX WARN: Code duplicated, block: B:225:0x036f A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:228:0x0378  */
    /* JADX WARN: Code duplicated, block: B:230:0x037e  */
    /* JADX WARN: Code duplicated, block: B:231:0x0380 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:236:0x0390  */
    /* JADX WARN: Code duplicated, block: B:238:0x03c9  */
    /* JADX WARN: Code duplicated, block: B:241:0x03e1  */
    /* JADX WARN: Code duplicated, block: B:244:0x03e6  */
    /* JADX WARN: Code duplicated, block: B:247:0x03ee  */
    /* JADX WARN: Code duplicated, block: B:249:0x03f1 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:251:0x03f4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:252:0x03f6  */
    /* JADX WARN: Code duplicated, block: B:254:0x03fa A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:260:0x0407  */
    /* JADX WARN: Code duplicated, block: B:262:0x041b  */
    /* JADX WARN: Code duplicated, block: B:264:0x0421 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:272:0x0435  */
    /* JADX WARN: Code duplicated, block: B:275:0x043d  */
    /* JADX WARN: Code duplicated, block: B:276:0x043f A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:279:0x0445 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:284:0x044e  */
    /* JADX WARN: Code duplicated, block: B:286:0x0452  */
    /* JADX WARN: Code duplicated, block: B:289:0x0458  */
    /* JADX WARN: Code duplicated, block: B:291:0x045c  */
    /* JADX WARN: Code duplicated, block: B:293:0x0460  */
    /* JADX WARN: Code duplicated, block: B:294:0x0462  */
    /* JADX WARN: Code duplicated, block: B:297:0x046a  */
    /* JADX WARN: Code duplicated, block: B:299:0x0470 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:303:0x0478  */
    /* JADX WARN: Code duplicated, block: B:304:0x047a  */
    /* JADX WARN: Code duplicated, block: B:307:0x048c  */
    /* JADX WARN: Code duplicated, block: B:309:0x0491  */
    /* JADX WARN: Code duplicated, block: B:310:0x0496  */
    /* JADX WARN: Code duplicated, block: B:312:0x0499  */
    /* JADX WARN: Code duplicated, block: B:314:0x049f A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:322:0x04ba  */
    /* JADX WARN: Code duplicated, block: B:356:0x0520  */
    public final void d(e0.d dVar, boolean z2, boolean z3, boolean z9, boolean z10, e0.i iVar, e0.i iVar2, int i6, boolean z11, d dVar2, d dVar3, int i10, int i11, int i12, int i13, float f10, boolean z12, boolean z13, boolean z14, boolean z15, boolean z16, int i14, int i15, int i16, int i17, float f11, boolean z17) {
        int iMin;
        int i18;
        int i19;
        int i20;
        e0.i iVarK;
        e0.i iVarK2;
        d dVar4;
        e0.i iVar3;
        int i21;
        int i22;
        boolean z18;
        boolean z19;
        boolean z20;
        boolean z21;
        boolean z22;
        e0.i iVar4;
        int i23;
        boolean z23;
        e0.i iVar5;
        e eVar;
        int iMax;
        boolean z24;
        int i24;
        int i25;
        int iD;
        int i26;
        int iMin2;
        int i27;
        HashSet hashSet;
        boolean z25;
        int i28;
        boolean z26;
        int i29;
        boolean z27;
        int i30;
        int i31;
        int i32;
        int i33;
        boolean z28;
        int i34 = i16;
        int i35 = i17;
        e0.i iVarK3 = dVar.k(dVar2);
        e0.i iVarK4 = dVar.k(dVar3);
        e0.i iVarK5 = dVar.k(dVar2.f11360f);
        e0.i iVarK6 = dVar.k(dVar3.f11360f);
        boolean zF = dVar2.f();
        boolean zF2 = dVar3.f();
        boolean zF3 = this.O.f();
        int i36 = zF2 ? (zF ? 1 : 0) + 1 : zF ? 1 : 0;
        if (zF3) {
            i36++;
        }
        int i37 = i36;
        int i38 = z12 ? 3 : i14;
        if (i6 == 0) {
            throw null;
        }
        int i39 = i6 - 1;
        boolean z29 = (i39 == 0 || i39 == 1 || i39 != 2 || i38 == 4) ? false : true;
        int i40 = this.f11377h;
        boolean z30 = z29;
        if (i40 != -1 && z2) {
            this.f11377h = -1;
            i11 = i40;
            z30 = false;
        }
        int i41 = this.f11379i;
        if (i41 == -1 || z2) {
            i41 = i11;
        } else {
            this.f11379i = -1;
            z30 = false;
        }
        int i42 = i41;
        if (this.f0 == 8) {
            iMin = 0;
            z30 = false;
        } else {
            iMin = i42;
        }
        if (z17) {
            if (!zF && !zF2 && !zF3) {
                dVar.d(iVarK3, i10);
            } else if (zF && !zF2) {
                i18 = 8;
                dVar.e(iVarK3, iVarK5, dVar2.d(), 8);
            }
            i18 = 8;
        } else {
            i18 = 8;
        }
        if (z30) {
            if (i37 == 2 || z12 || !(i38 == 1 || i38 == 0)) {
                if (i34 == -2) {
                    i34 = iMin;
                }
                if (i35 == -2) {
                    i35 = iMin;
                }
                if (iMin > 0 && i38 != 1) {
                    iMin = 0;
                }
                if (i34 > 0) {
                    dVar.f(iVarK4, iVarK3, i34, 8);
                    iMin = Math.max(iMin, i34);
                }
                if (i35 > 0) {
                    if ((z3 && i38 == 1) ? false : true) {
                        i19 = 8;
                        dVar.g(iVarK4, iVarK3, i35, 8);
                    } else {
                        i19 = 8;
                    }
                    iMin = Math.min(iMin, i35);
                } else {
                    i19 = 8;
                }
                if (i38 == 1) {
                    if (z3) {
                        dVar.e(iVarK4, iVarK3, iMin, i19);
                    } else if (z14) {
                        dVar.e(iVarK4, iVarK3, iMin, 5);
                        dVar.g(iVarK4, iVarK3, iMin, i19);
                    } else {
                        dVar.e(iVarK4, iVarK3, iMin, 5);
                        dVar.g(iVarK4, iVarK3, iMin, i19);
                    }
                } else if (i38 == 2) {
                    c cVar = c.TOP;
                    c cVar2 = c.BOTTOM;
                    c cVar3 = dVar2.f11359e;
                    if (cVar3 == cVar || cVar3 == cVar2) {
                        iVarK = dVar.k(this.S.g(cVar));
                        iVarK2 = dVar.k(this.S.g(cVar2));
                    } else {
                        iVarK = dVar.k(this.S.g(c.LEFT));
                        iVarK2 = dVar.k(this.S.g(c.RIGHT));
                    }
                    e0.c cVarL = dVar.l();
                    cVarL.f9141d.c(iVarK4, -1.0f);
                    cVarL.f9141d.c(iVarK3, 1.0f);
                    cVarL.f9141d.c(iVarK2, f11);
                    cVarL.f9141d.c(iVarK, -f11);
                    dVar.c(cVarL);
                    if (z3) {
                        z30 = false;
                    }
                    i20 = i34;
                } else {
                    i37 = i37 == true ? 1 : 0;
                    i20 = i34;
                    z10 = true;
                }
            } else {
                int iMax2 = Math.max(i34, iMin);
                if (i35 > 0) {
                    iMax2 = Math.min(i35, iMax2);
                }
                dVar.e(iVarK4, iVarK3, iMax2, 8);
                z10 = z10;
                i37 = i37 == true ? 1 : 0;
                i20 = i34;
                z30 = false;
            }
            if (z17 || z14) {
                boolean z31 = z10;
                if (i37 >= 2 && z3 && z31) {
                    dVar.f(iVarK3, iVar, 0, 8);
                    d dVar5 = this.L;
                    boolean z32 = z2 || dVar5.f11360f == null;
                    if (!z2 && (dVar4 = dVar5.f11360f) != null) {
                        e eVar2 = dVar4.f11358d;
                        if (eVar2.V != 0.0f) {
                            int[] iArr = eVar2.f11392o0;
                            if (iArr[0] == 3 && iArr[1] == 3) {
                                z32 = true;
                            } else {
                                z32 = false;
                            }
                        } else {
                            z32 = false;
                        }
                    }
                    if (z32) {
                        dVar.f(iVar2, iVarK4, 0, 8);
                        return;
                    }
                    return;
                }
                return;
            }
            if (zF || zF2 || zF3) {
                if (!zF || zF2) {
                    if (zF || !zF2) {
                        iVar3 = iVarK6;
                        if (zF && zF2) {
                            e eVar3 = dVar2.f11360f.f11358d;
                            dVar3 = dVar3;
                            e eVar4 = dVar3.f11360f.f11358d;
                            e eVar5 = this.S;
                            int i43 = 6;
                            if (z30) {
                                if (i38 == 0) {
                                    if (i35 != 0 || i20 != 0) {
                                        i32 = 5;
                                        i33 = 5;
                                        z28 = false;
                                        z18 = true;
                                        z19 = true;
                                    } else if (iVarK5.f9174l && iVar3.f9174l) {
                                        dVar.e(iVarK3, iVarK5, dVar2.d(), 8);
                                        dVar.e(iVarK4, iVar3, -dVar3.d(), 8);
                                        return;
                                    } else {
                                        i32 = 8;
                                        i33 = 8;
                                        z28 = true;
                                        z18 = false;
                                        z19 = false;
                                    }
                                    if ((eVar3 instanceof a) || (eVar4 instanceof a)) {
                                        i21 = i32;
                                        i38 = i38;
                                        i43 = 6;
                                        z20 = z28;
                                        i22 = 4;
                                    } else {
                                        i21 = i32;
                                        i43 = 6;
                                        z20 = z28;
                                        i22 = i33;
                                        i38 = i38;
                                    }
                                } else {
                                    if (i38 == 2) {
                                        if ((eVar3 instanceof a) || (eVar4 instanceof a)) {
                                            i21 = 5;
                                        } else {
                                            i38 = i38;
                                            i43 = 6;
                                            i21 = 5;
                                            i22 = 5;
                                        }
                                        z18 = true;
                                        z19 = true;
                                        z20 = false;
                                    } else {
                                        if (i38 == 1) {
                                            i21 = 8;
                                        } else if (i38 == 3) {
                                            i38 = i38;
                                            if (this.A == -1) {
                                                if (z15) {
                                                    i43 = z3 ? 5 : 4;
                                                } else {
                                                    i43 = 8;
                                                }
                                                i21 = 8;
                                            } else if (z12) {
                                                if (i15 == 2 || i15 == 1) {
                                                    i30 = 5;
                                                    i31 = 4;
                                                } else {
                                                    i30 = 8;
                                                    i31 = 5;
                                                }
                                                i21 = i30;
                                                i22 = i31;
                                                i43 = 6;
                                                z18 = true;
                                                z19 = true;
                                                z20 = true;
                                            } else {
                                                if (i35 > 0) {
                                                    i43 = 6;
                                                    i21 = 5;
                                                } else {
                                                    if (i35 != 0 || i20 != 0) {
                                                        i21 = 5;
                                                    } else if (z15) {
                                                        i21 = (eVar3 == eVar5 || eVar4 == eVar5) ? 5 : 4;
                                                    } else {
                                                        iVar2 = iVar2;
                                                        i43 = 6;
                                                        i21 = 5;
                                                        i22 = 8;
                                                    }
                                                    i22 = 4;
                                                }
                                                z18 = true;
                                                z19 = true;
                                                z20 = true;
                                            }
                                            i22 = 5;
                                            z18 = true;
                                            z19 = true;
                                            z20 = true;
                                        } else {
                                            i21 = 5;
                                            i22 = 4;
                                            z18 = false;
                                            z19 = false;
                                        }
                                        if (z18 || iVarK5 != iVar3 || eVar3 == eVar5) {
                                            z21 = z18;
                                            z22 = true;
                                        } else {
                                            z22 = false;
                                            z21 = false;
                                        }
                                        if (z19) {
                                            if (z30 && !z13 && !z15 && iVarK5 == iVar && iVar3 == iVar2) {
                                                z27 = false;
                                                i29 = 8;
                                                i28 = 8;
                                                z26 = false;
                                            } else {
                                                i28 = i43;
                                                z26 = z22;
                                                i29 = i21;
                                                z27 = z3;
                                            }
                                            iVar4 = iVarK4;
                                            dVar.b(iVarK3, iVarK5, dVar2.d(), f10, iVar3, iVarK4, dVar3.d(), i28);
                                            z23 = z27;
                                            i23 = i29;
                                            z22 = z26;
                                        } else {
                                            iVar4 = iVarK4;
                                            i23 = i21;
                                            z23 = z3;
                                        }
                                        if (this.f0 == 8) {
                                            hashSet = dVar3.f11355a;
                                            if (hashSet == null && hashSet.size() > 0) {
                                                z25 = true;
                                            } else {
                                                z25 = false;
                                            }
                                            if (!z25) {
                                                return;
                                            }
                                        }
                                        if (z21) {
                                            if (z23) {
                                                iVar5 = iVar3;
                                                if (iVarK5 != iVar5 && !z30 && ((eVar3 instanceof a) || (eVar4 instanceof a))) {
                                                    i23 = 6;
                                                }
                                            } else {
                                                iVar5 = iVar3;
                                            }
                                            dVar.f(iVarK3, iVarK5, dVar2.d(), i23);
                                            iVarK4 = iVar4;
                                            dVar.g(iVarK4, iVar5, -dVar3.d(), i23);
                                        } else {
                                            iVar5 = iVar3;
                                            iVarK4 = iVar4;
                                        }
                                        if (z23 || !z16 || (eVar3 instanceof a) || (eVar4 instanceof a)) {
                                            eVar = eVar5;
                                        } else {
                                            eVar = eVar5;
                                            if (eVar4 != eVar) {
                                                i23 = 6;
                                                iMax = 6;
                                                z24 = true;
                                            }
                                            if (z24) {
                                                if (z20 && (!z15 || z9)) {
                                                    if (eVar3 != eVar && eVar4 != eVar) {
                                                        i43 = iMax;
                                                    }
                                                    if ((eVar3 instanceof g) || (eVar4 instanceof g)) {
                                                        i43 = 5;
                                                    }
                                                    if ((eVar3 instanceof a) || (eVar4 instanceof a)) {
                                                        i43 = 5;
                                                    }
                                                    if (z15) {
                                                        i27 = 5;
                                                    } else {
                                                        i27 = i43;
                                                    }
                                                    iMax = Math.max(i27, iMax);
                                                }
                                                if (z23) {
                                                    iMin2 = Math.min(i23, iMax);
                                                    if (z12 || z15 || !(eVar3 == eVar || eVar4 == eVar)) {
                                                        i26 = iMin2;
                                                    } else {
                                                        i26 = 4;
                                                    }
                                                } else {
                                                    i26 = iMax;
                                                }
                                                dVar.e(iVarK3, iVarK5, dVar2.d(), i26);
                                                dVar.e(iVarK4, iVar5, -dVar3.d(), i26);
                                            }
                                            if (z23) {
                                                if (iVar == iVarK5) {
                                                    iD = dVar2.d();
                                                } else {
                                                    iD = 0;
                                                }
                                                if (iVarK5 != iVar) {
                                                    dVar.f(iVarK3, iVar, iD, 5);
                                                }
                                            }
                                            if (z23 || !z30 || i12 != 0 || i20 != 0) {
                                                i24 = 5;
                                            } else if (z30 && i38 == 3) {
                                                dVar.f(iVarK4, iVarK3, 0, 8);
                                                i25 = 5;
                                            } else {
                                                i24 = 5;
                                                dVar.f(iVarK4, iVarK3, 0, 5);
                                            }
                                            i25 = i24;
                                        }
                                        iMax = i22;
                                        z24 = z22;
                                        if (z24) {
                                            if (z20) {
                                                if (eVar3 != eVar) {
                                                    i43 = iMax;
                                                }
                                                if (eVar3 instanceof g) {
                                                    i43 = 5;
                                                } else {
                                                    i43 = 5;
                                                }
                                                if (eVar3 instanceof a) {
                                                    i43 = 5;
                                                } else {
                                                    i43 = 5;
                                                }
                                                if (z15) {
                                                    i27 = 5;
                                                } else {
                                                    i27 = i43;
                                                }
                                                iMax = Math.max(i27, iMax);
                                            }
                                            if (z23) {
                                                iMin2 = Math.min(i23, iMax);
                                                if (z12) {
                                                    i26 = iMin2;
                                                } else {
                                                    i26 = iMin2;
                                                }
                                            } else {
                                                i26 = iMax;
                                            }
                                            dVar.e(iVarK3, iVarK5, dVar2.d(), i26);
                                            dVar.e(iVarK4, iVar5, -dVar3.d(), i26);
                                        }
                                        if (z23) {
                                            if (iVar == iVarK5) {
                                                iD = dVar2.d();
                                            } else {
                                                iD = 0;
                                            }
                                            if (iVarK5 != iVar) {
                                                dVar.f(iVarK3, iVar, iD, 5);
                                            }
                                        }
                                        if (z23) {
                                            i24 = 5;
                                            i25 = i24;
                                        } else {
                                            i24 = 5;
                                            i25 = i24;
                                        }
                                    }
                                    i22 = 4;
                                    z18 = true;
                                    z19 = true;
                                    z20 = false;
                                }
                                iVar2 = iVar2;
                                if (z18) {
                                    z21 = z18;
                                    z22 = true;
                                } else {
                                    z21 = z18;
                                    z22 = true;
                                }
                                if (z19) {
                                    if (z30) {
                                        i28 = i43;
                                        z26 = z22;
                                        i29 = i21;
                                        z27 = z3;
                                    } else {
                                        i28 = i43;
                                        z26 = z22;
                                        i29 = i21;
                                        z27 = z3;
                                    }
                                    iVar4 = iVarK4;
                                    dVar.b(iVarK3, iVarK5, dVar2.d(), f10, iVar3, iVarK4, dVar3.d(), i28);
                                    z23 = z27;
                                    i23 = i29;
                                    z22 = z26;
                                } else {
                                    iVar4 = iVarK4;
                                    i23 = i21;
                                    z23 = z3;
                                }
                                if (this.f0 == 8) {
                                    hashSet = dVar3.f11355a;
                                    if (hashSet == null) {
                                        z25 = false;
                                    } else {
                                        z25 = true;
                                    }
                                    if (!z25) {
                                        return;
                                    }
                                }
                                if (z21) {
                                    if (z23) {
                                        iVar5 = iVar3;
                                        if (iVarK5 != iVar5) {
                                            i23 = 6;
                                        }
                                    } else {
                                        iVar5 = iVar3;
                                    }
                                    dVar.f(iVarK3, iVarK5, dVar2.d(), i23);
                                    iVarK4 = iVar4;
                                    dVar.g(iVarK4, iVar5, -dVar3.d(), i23);
                                } else {
                                    iVar5 = iVar3;
                                    iVarK4 = iVar4;
                                }
                                if (z23) {
                                    eVar = eVar5;
                                    iMax = i22;
                                    z24 = z22;
                                } else {
                                    eVar = eVar5;
                                    iMax = i22;
                                    z24 = z22;
                                }
                                if (z24) {
                                    if (z20) {
                                        if (eVar3 != eVar) {
                                            i43 = iMax;
                                        }
                                        if (eVar3 instanceof g) {
                                            i43 = 5;
                                        } else {
                                            i43 = 5;
                                        }
                                        if (eVar3 instanceof a) {
                                            i43 = 5;
                                        } else {
                                            i43 = 5;
                                        }
                                        if (z15) {
                                            i27 = 5;
                                        } else {
                                            i27 = i43;
                                        }
                                        iMax = Math.max(i27, iMax);
                                    }
                                    if (z23) {
                                        iMin2 = Math.min(i23, iMax);
                                        if (z12) {
                                            i26 = iMin2;
                                        } else {
                                            i26 = iMin2;
                                        }
                                    } else {
                                        i26 = iMax;
                                    }
                                    dVar.e(iVarK3, iVarK5, dVar2.d(), i26);
                                    dVar.e(iVarK4, iVar5, -dVar3.d(), i26);
                                }
                                if (z23) {
                                    if (iVar == iVarK5) {
                                        iD = dVar2.d();
                                    } else {
                                        iD = 0;
                                    }
                                    if (iVarK5 != iVar) {
                                        dVar.f(iVarK3, iVar, iD, 5);
                                    }
                                }
                                if (z23) {
                                    i24 = 5;
                                    i25 = i24;
                                } else {
                                    i24 = 5;
                                    i25 = i24;
                                }
                            } else {
                                if (iVarK5.f9174l && iVar3.f9174l) {
                                    dVar.b(iVarK3, iVarK5, dVar2.d(), f10, iVar3, iVarK4, dVar3.d(), 8);
                                    if (z3 && z10) {
                                        int iD2 = dVar3.f11360f != null ? dVar3.d() : 0;
                                        if (iVar3 != iVar2) {
                                            dVar.f(iVar2, iVarK4, iD2, 5);
                                            return;
                                        }
                                        return;
                                    }
                                    return;
                                }
                                i21 = 5;
                                i22 = 4;
                                z18 = true;
                                z19 = true;
                            }
                            z20 = false;
                            if (z18) {
                                z21 = z18;
                                z22 = true;
                            } else {
                                z21 = z18;
                                z22 = true;
                            }
                            if (z19) {
                                if (z30) {
                                    i28 = i43;
                                    z26 = z22;
                                    i29 = i21;
                                    z27 = z3;
                                } else {
                                    i28 = i43;
                                    z26 = z22;
                                    i29 = i21;
                                    z27 = z3;
                                }
                                iVar4 = iVarK4;
                                dVar.b(iVarK3, iVarK5, dVar2.d(), f10, iVar3, iVarK4, dVar3.d(), i28);
                                z23 = z27;
                                i23 = i29;
                                z22 = z26;
                            } else {
                                iVar4 = iVarK4;
                                i23 = i21;
                                z23 = z3;
                            }
                            if (this.f0 == 8) {
                                hashSet = dVar3.f11355a;
                                if (hashSet == null) {
                                    z25 = false;
                                } else {
                                    z25 = true;
                                }
                                if (!z25) {
                                    return;
                                }
                            }
                            if (z21) {
                                if (z23) {
                                    iVar5 = iVar3;
                                    if (iVarK5 != iVar5) {
                                        i23 = 6;
                                    }
                                } else {
                                    iVar5 = iVar3;
                                }
                                dVar.f(iVarK3, iVarK5, dVar2.d(), i23);
                                iVarK4 = iVar4;
                                dVar.g(iVarK4, iVar5, -dVar3.d(), i23);
                            } else {
                                iVar5 = iVar3;
                                iVarK4 = iVar4;
                            }
                            if (z23) {
                                eVar = eVar5;
                                iMax = i22;
                                z24 = z22;
                            } else {
                                eVar = eVar5;
                                iMax = i22;
                                z24 = z22;
                            }
                            if (z24) {
                                if (z20) {
                                    if (eVar3 != eVar) {
                                        i43 = iMax;
                                    }
                                    if (eVar3 instanceof g) {
                                        i43 = 5;
                                    } else {
                                        i43 = 5;
                                    }
                                    if (eVar3 instanceof a) {
                                        i43 = 5;
                                    } else {
                                        i43 = 5;
                                    }
                                    if (z15) {
                                        i27 = 5;
                                    } else {
                                        i27 = i43;
                                    }
                                    iMax = Math.max(i27, iMax);
                                }
                                if (z23) {
                                    iMin2 = Math.min(i23, iMax);
                                    if (z12) {
                                        i26 = iMin2;
                                    } else {
                                        i26 = iMin2;
                                    }
                                } else {
                                    i26 = iMax;
                                }
                                dVar.e(iVarK3, iVarK5, dVar2.d(), i26);
                                dVar.e(iVarK4, iVar5, -dVar3.d(), i26);
                            }
                            if (z23) {
                                if (iVar == iVarK5) {
                                    iD = dVar2.d();
                                } else {
                                    iD = 0;
                                }
                                if (iVarK5 != iVar) {
                                    dVar.f(iVarK3, iVar, iD, 5);
                                }
                            }
                            if (z23) {
                                i24 = 5;
                                i25 = i24;
                            } else {
                                i24 = 5;
                                i25 = i24;
                            }
                        }
                    } else {
                        iVar3 = iVarK6;
                        dVar.e(iVarK4, iVar3, -dVar3.d(), 8);
                        if (z3) {
                            dVar.f(iVarK3, iVar, 0, 5);
                            dVar3 = dVar3;
                            i24 = 5;
                            iVar5 = iVar3;
                            iVarK4 = iVarK4;
                            z10 = z10;
                        }
                        z23 = z3;
                        i25 = i24;
                    }
                    iVar5 = iVar3;
                } else {
                    z23 = z3;
                    dVar3 = dVar3;
                    iVarK4 = iVarK4;
                    z10 = z10;
                    i25 = (z3 && (dVar2.f11360f.f11358d instanceof a)) ? 8 : 5;
                    iVar5 = iVarK6;
                }
                if (z23 || !z10) {
                    return;
                }
                int iD3 = dVar3.f11360f != null ? dVar3.d() : 0;
                if (iVar5 != iVar2) {
                    dVar.f(iVar2, iVarK4, iD3, i25);
                    return;
                }
                return;
            }
            iVar5 = iVarK6;
            i24 = 5;
            z23 = z3;
            i25 = i24;
            if (z23) {
                return;
            } else {
                return;
            }
        }
        if (z11) {
            dVar.e(iVarK4, iVarK3, 0, 3);
            if (i12 > 0) {
                dVar.f(iVarK4, iVarK3, i12, i18);
            }
            if (i13 < Integer.MAX_VALUE) {
                dVar.g(iVarK4, iVarK3, i13, i18);
            }
        } else {
            dVar.e(iVarK4, iVarK3, iMin, i18);
        }
        i20 = i34;
        if (z17) {
        }
        boolean z33 = z10;
        if (i37 >= 2) {
        }
    }

    public final void e(e0.d dVar) {
        dVar.k(this.H);
        dVar.k(this.I);
        dVar.k(this.J);
        dVar.k(this.K);
        if (this.Z > 0) {
            dVar.k(this.L);
        }
    }

    public final void f() {
        if (this.f11370d == null) {
            this.f11370d = new h0.j(this);
        }
        if (this.f11372e == null) {
            this.f11372e = new l(this);
        }
    }

    public d g(c cVar) {
        switch (cVar.ordinal()) {
            case 0:
                return null;
            case 1:
                return this.H;
            case 2:
                return this.I;
            case 3:
                return this.J;
            case 4:
                return this.K;
            case 5:
                return this.L;
            case 6:
                return this.O;
            case 7:
                return this.M;
            case 8:
                return this.N;
            default:
                throw new AssertionError(cVar.name());
        }
    }

    public final int h(int i6) {
        int[] iArr = this.f11392o0;
        if (i6 == 0) {
            return iArr[0];
        }
        if (i6 == 1) {
            return iArr[1];
        }
        return 0;
    }

    public final int i() {
        if (this.f0 == 8) {
            return 0;
        }
        return this.U;
    }

    public final e j(int i6) {
        d dVar;
        d dVar2;
        if (i6 != 0) {
            if (i6 == 1 && (dVar2 = (dVar = this.K).f11360f) != null && dVar2.f11360f == dVar) {
                return dVar2.f11358d;
            }
            return null;
        }
        d dVar3 = this.J;
        d dVar4 = dVar3.f11360f;
        if (dVar4 == null || dVar4.f11360f != dVar3) {
            return null;
        }
        return dVar4.f11358d;
    }

    public final e k(int i6) {
        d dVar;
        d dVar2;
        if (i6 != 0) {
            if (i6 == 1 && (dVar2 = (dVar = this.I).f11360f) != null && dVar2.f11360f == dVar) {
                return dVar2.f11358d;
            }
            return null;
        }
        d dVar3 = this.H;
        d dVar4 = dVar3.f11360f;
        if (dVar4 == null || dVar4.f11360f != dVar3) {
            return null;
        }
        return dVar4.f11358d;
    }

    public void l(StringBuilder sb2) {
        sb2.append(BinderChecker.LINE_PREFIX + this.f11381j + ":{\n");
        StringBuilder sb3 = new StringBuilder("    actualWidth:");
        sb3.append(this.T);
        sb2.append(sb3.toString());
        sb2.append(ParserConstants.NEW_LINE);
        sb2.append("    actualHeight:" + this.U);
        sb2.append(ParserConstants.NEW_LINE);
        sb2.append("    actualLeft:" + this.X);
        sb2.append(ParserConstants.NEW_LINE);
        sb2.append("    actualTop:" + this.Y);
        sb2.append(ParserConstants.NEW_LINE);
        n(sb2, "left", this.H);
        n(sb2, "top", this.I);
        n(sb2, "right", this.J);
        n(sb2, "bottom", this.K);
        n(sb2, "baseline", this.L);
        n(sb2, "centerX", this.M);
        n(sb2, "centerY", this.N);
        int i6 = this.T;
        int i10 = this.f11365a0;
        int[] iArr = this.C;
        int i11 = iArr[0];
        int i12 = this.f11398u;
        int i13 = this.f11395r;
        float f10 = this.w;
        float[] fArr = this.f11382j0;
        float f11 = fArr[0];
        m(sb2, "    width", i6, i10, i11, i12, i13, f10);
        int i14 = this.U;
        int i15 = this.f11367b0;
        int i16 = iArr[1];
        int i17 = this.f11400x;
        int i18 = this.f11396s;
        float f12 = this.f11402z;
        float f13 = fArr[1];
        m(sb2, "    height", i14, i15, i16, i17, i18, f12);
        float f14 = this.V;
        int i19 = this.W;
        if (f14 != 0.0f) {
            sb2.append("    dimensionRatio");
            sb2.append(" :  [");
            sb2.append(f14);
            sb2.append(",");
            sb2.append(i19);
            sb2.append("");
            sb2.append("],\n");
        }
        E(sb2, "    horizontalBias", this.f11369c0, 0.5f);
        E(sb2, "    verticalBias", this.f11371d0, 0.5f);
        D(this.f11378h0, 0, "    horizontalChainStyle", sb2);
        D(this.f11380i0, 0, "    verticalChainStyle", sb2);
        sb2.append("  }");
    }

    public final int o() {
        if (this.f0 == 8) {
            return 0;
        }
        return this.T;
    }

    public final int p() {
        e eVar = this.S;
        return (eVar == null || !(eVar instanceof f)) ? this.X : ((f) eVar).f11409w0 + this.X;
    }

    public final int q() {
        e eVar = this.S;
        return (eVar == null || !(eVar instanceof f)) ? this.Y : ((f) eVar).f11410x0 + this.Y;
    }

    public final boolean r(int i6) {
        if (i6 == 0) {
            return (this.H.f11360f != null ? 1 : 0) + (this.J.f11360f != null ? 1 : 0) < 2;
        }
        return ((this.I.f11360f != null ? 1 : 0) + (this.K.f11360f != null ? 1 : 0)) + (this.L.f11360f != null ? 1 : 0) < 2;
    }

    public final boolean s(int i6, int i10) {
        d dVar;
        d dVar2;
        d dVar3;
        d dVar4;
        if (i6 == 0) {
            d dVar5 = this.H;
            d dVar6 = dVar5.f11360f;
            if (dVar6 != null && dVar6.f11357c && (dVar4 = (dVar3 = this.J).f11360f) != null && dVar4.f11357c) {
                return (dVar4.c() - dVar3.d()) - (dVar5.d() + dVar5.f11360f.c()) >= i10;
            }
        } else {
            d dVar7 = this.I;
            d dVar8 = dVar7.f11360f;
            if (dVar8 != null && dVar8.f11357c && (dVar2 = (dVar = this.K).f11360f) != null && dVar2.f11357c) {
                return (dVar2.c() - dVar.d()) - (dVar7.d() + dVar7.f11360f.c()) >= i10;
            }
        }
        return false;
    }

    public final void t(c cVar, e eVar, c cVar2, int i6, int i10) {
        g(cVar).a(eVar.g(cVar2), i6, i10);
    }

    public String toString() {
        StringBuilder sbO = com.honeyspace.ui.common.parser.a.o("");
        sbO.append(this.f11376g0 != null ? com.honeyspace.ui.common.parser.a.m(new StringBuilder("id: "), this.f11376g0, " ") : "");
        sbO.append("(");
        sbO.append(this.X);
        sbO.append(", ");
        sbO.append(this.Y);
        sbO.append(") - (");
        sbO.append(this.T);
        sbO.append(" x ");
        return com.honeyspace.ui.common.parser.a.l(sbO, this.U, ")");
    }

    public final boolean u(int i6) {
        d dVar;
        d dVar2;
        int i10 = i6 * 2;
        d[] dVarArr = this.P;
        d dVar3 = dVarArr[i10];
        d dVar4 = dVar3.f11360f;
        return (dVar4 == null || dVar4.f11360f == dVar3 || (dVar2 = (dVar = dVarArr[i10 + 1]).f11360f) == null || dVar2.f11360f != dVar) ? false : true;
    }

    public final boolean v() {
        d dVar = this.H;
        d dVar2 = dVar.f11360f;
        if (dVar2 != null && dVar2.f11360f == dVar) {
            return true;
        }
        d dVar3 = this.J;
        d dVar4 = dVar3.f11360f;
        return dVar4 != null && dVar4.f11360f == dVar3;
    }

    public final boolean w() {
        d dVar = this.I;
        d dVar2 = dVar.f11360f;
        if (dVar2 != null && dVar2.f11360f == dVar) {
            return true;
        }
        d dVar3 = this.K;
        d dVar4 = dVar3.f11360f;
        return dVar4 != null && dVar4.f11360f == dVar3;
    }

    public final boolean x() {
        return this.f11375g && this.f0 != 8;
    }

    public boolean y() {
        return this.f11383k || (this.H.f11357c && this.J.f11357c);
    }

    public boolean z() {
        return this.f11385l || (this.I.f11357c && this.K.f11357c);
    }
}
