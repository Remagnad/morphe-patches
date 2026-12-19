package g0;

import com.honeyspace.common.constants.ParserConstants;
import h0.m;
import h0.n;
import java.io.Serializable;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class f extends j {

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public int f11405s0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public int f11409w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public int f11410x0;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public final fe.g f11403q0 = new fe.g(this);

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public final h0.e f11404r0 = new h0.e(this);

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public androidx.constraintlayout.widget.e f11406t0 = null;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public boolean f11407u0 = false;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public final e0.d f11408v0 = new e0.d();

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public int f11411y0 = 0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public int f11412z0 = 0;
    public b[] A0 = new b[4];
    public b[] B0 = new b[4];
    public int C0 = 257;
    public boolean D0 = false;
    public boolean E0 = false;
    public WeakReference F0 = null;
    public WeakReference G0 = null;
    public WeakReference H0 = null;
    public WeakReference I0 = null;
    public final HashSet J0 = new HashSet();
    public final h0.b K0 = new h0.b();

    public static void R(e eVar, androidx.constraintlayout.widget.e eVar2, h0.b bVar) {
        int i6;
        int i10;
        if (eVar2 == null) {
            return;
        }
        if (eVar.f0 == 8 || (eVar instanceof g) || (eVar instanceof a)) {
            bVar.f12582e = 0;
            bVar.f12583f = 0;
            return;
        }
        int[] iArr = eVar.f11392o0;
        bVar.f12578a = iArr[0];
        bVar.f12579b = iArr[1];
        bVar.f12580c = eVar.o();
        bVar.f12581d = eVar.i();
        bVar.f12586i = false;
        bVar.f12587j = 0;
        boolean z2 = bVar.f12578a == 3;
        boolean z3 = bVar.f12579b == 3;
        boolean z9 = z2 && eVar.V > 0.0f;
        boolean z10 = z3 && eVar.V > 0.0f;
        if (z2 && eVar.r(0) && eVar.f11395r == 0 && !z9) {
            bVar.f12578a = 2;
            if (z3 && eVar.f11396s == 0) {
                bVar.f12578a = 1;
            }
            z2 = false;
        }
        if (z3 && eVar.r(1) && eVar.f11396s == 0 && !z10) {
            bVar.f12579b = 2;
            if (z2 && eVar.f11395r == 0) {
                bVar.f12579b = 1;
            }
            z3 = false;
        }
        if (eVar.y()) {
            bVar.f12578a = 1;
            z2 = false;
        }
        if (eVar.z()) {
            bVar.f12579b = 1;
            z3 = false;
        }
        int[] iArr2 = eVar.f11397t;
        if (z9) {
            if (iArr2[0] == 4) {
                bVar.f12578a = 1;
            } else if (!z3) {
                if (bVar.f12579b == 1) {
                    i10 = bVar.f12581d;
                } else {
                    bVar.f12578a = 2;
                    eVar2.b(eVar, bVar);
                    i10 = bVar.f12583f;
                }
                bVar.f12578a = 1;
                bVar.f12580c = (int) (eVar.V * i10);
            }
        }
        if (z10) {
            if (iArr2[1] == 4) {
                bVar.f12579b = 1;
            } else if (!z2) {
                if (bVar.f12578a == 1) {
                    i6 = bVar.f12580c;
                } else {
                    bVar.f12579b = 2;
                    eVar2.b(eVar, bVar);
                    i6 = bVar.f12582e;
                }
                bVar.f12579b = 1;
                if (eVar.W == -1) {
                    bVar.f12581d = (int) (i6 / eVar.V);
                } else {
                    bVar.f12581d = (int) (eVar.V * i6);
                }
            }
        }
        eVar2.b(eVar, bVar);
        eVar.K(bVar.f12582e);
        eVar.H(bVar.f12583f);
        eVar.E = bVar.f12585h;
        int i11 = bVar.f12584g;
        eVar.Z = i11;
        eVar.E = i11 > 0;
        bVar.f12587j = 0;
    }

    @Override // g0.j, g0.e
    public final void A() {
        this.f11408v0.t();
        this.f11409w0 = 0;
        this.f11410x0 = 0;
        super.A();
    }

    @Override // g0.e
    public final void L(boolean z2, boolean z3) {
        super.L(z2, z3);
        int size = this.f11421p0.size();
        for (int i6 = 0; i6 < size; i6++) {
            ((e) this.f11421p0.get(i6)).L(z2, z3);
        }
    }

    /* JADX WARN: Code duplicated, block: B:340:0x05bb  */
    /* JADX WARN: Code duplicated, block: B:354:0x05ea  */
    /* JADX WARN: Code duplicated, block: B:370:0x0615  */
    /* JADX WARN: Code duplicated, block: B:375:0x062b  */
    /* JADX WARN: Code duplicated, block: B:387:0x0658  */
    /* JADX WARN: Code duplicated, block: B:392:0x0669  */
    /* JADX WARN: Code duplicated, block: B:399:0x0678  */
    /* JADX WARN: Code duplicated, block: B:402:0x0682  */
    /* JADX WARN: Code duplicated, block: B:404:0x068e  */
    /* JADX WARN: Code duplicated, block: B:408:0x069f  */
    /* JADX WARN: Code duplicated, block: B:411:0x06b0 A[Catch: Exception -> 0x076e, LOOP:12: B:410:0x06ae->B:411:0x06b0, LOOP_END, TryCatch #0 {Exception -> 0x076e, blocks: (B:409:0x06a2, B:411:0x06b0, B:412:0x06be), top: B:533:0x06a2 }] */
    /* JADX WARN: Code duplicated, block: B:418:0x06cc A[Catch: Exception -> 0x06e8, TRY_LEAVE, TryCatch #4 {Exception -> 0x06e8, blocks: (B:416:0x06c6, B:418:0x06cc, B:422:0x06e1, B:430:0x06f2, B:432:0x06f8), top: B:541:0x06c6 }] */
    /* JADX WARN: Code duplicated, block: B:428:0x06ee A[Catch: Exception -> 0x0762, PHI: r25
      0x06ee: PHI (r25v10 g0.d) = (r25v3 g0.d), (r25v3 g0.d), (r25v9 g0.d) binds: [B:415:0x06c4, B:417:0x06ca, B:422:0x06e1] A[DONT_GENERATE, DONT_INLINE], TRY_ENTER, TRY_LEAVE, TryCatch #5 {Exception -> 0x0762, blocks: (B:413:0x06c1, B:428:0x06ee, B:435:0x0714, B:437:0x0718, B:439:0x071e, B:443:0x0733, B:449:0x073e, B:451:0x0742, B:453:0x0748), top: B:543:0x06c1 }] */
    /* JADX WARN: Code duplicated, block: B:430:0x06f2 A[Catch: Exception -> 0x06e8, TRY_ENTER, TryCatch #4 {Exception -> 0x06e8, blocks: (B:416:0x06c6, B:418:0x06cc, B:422:0x06e1, B:430:0x06f2, B:432:0x06f8), top: B:541:0x06c6 }] */
    /* JADX WARN: Code duplicated, block: B:437:0x0718 A[Catch: Exception -> 0x0762, TryCatch #5 {Exception -> 0x0762, blocks: (B:413:0x06c1, B:428:0x06ee, B:435:0x0714, B:437:0x0718, B:439:0x071e, B:443:0x0733, B:449:0x073e, B:451:0x0742, B:453:0x0748), top: B:543:0x06c1 }] */
    /* JADX WARN: Code duplicated, block: B:451:0x0742 A[Catch: Exception -> 0x0762, TryCatch #5 {Exception -> 0x0762, blocks: (B:413:0x06c1, B:428:0x06ee, B:435:0x0714, B:437:0x0718, B:439:0x071e, B:443:0x0733, B:449:0x073e, B:451:0x0742, B:453:0x0748), top: B:543:0x06c1 }] */
    /* JADX WARN: Code duplicated, block: B:458:0x0764  */
    /* JADX WARN: Code duplicated, block: B:468:0x078c  */
    /* JADX WARN: Code duplicated, block: B:470:0x07a4  */
    /* JADX WARN: Code duplicated, block: B:472:0x07ba  */
    /* JADX WARN: Code duplicated, block: B:476:0x07c1  */
    /* JADX WARN: Code duplicated, block: B:478:0x07c4  */
    /* JADX WARN: Code duplicated, block: B:47:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:481:0x07d3  */
    /* JADX WARN: Code duplicated, block: B:483:0x07dc A[LOOP:15: B:482:0x07da->B:483:0x07dc, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:487:0x07f0 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:492:0x07fc A[LOOP:14: B:491:0x07fa->B:492:0x07fc, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:495:0x0830  */
    /* JADX WARN: Code duplicated, block: B:497:0x0836  */
    /* JADX WARN: Code duplicated, block: B:499:0x0842  */
    /* JADX WARN: Code duplicated, block: B:504:0x0862  */
    /* JADX WARN: Code duplicated, block: B:505:0x086e  */
    /* JADX WARN: Code duplicated, block: B:508:0x0881  */
    /* JADX WARN: Code duplicated, block: B:509:0x088a  */
    /* JADX WARN: Code duplicated, block: B:511:0x088e  */
    /* JADX WARN: Code duplicated, block: B:513:0x0894 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:516:0x089c  */
    /* JADX WARN: Code duplicated, block: B:519:0x08ab A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:523:0x08c0  */
    /* JADX WARN: Code duplicated, block: B:526:0x08c6  */
    /* JADX WARN: Code duplicated, block: B:530:0x08d5  */
    /* JADX WARN: Code duplicated, block: B:541:0x06c6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:591:0x0693 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:594:0x08c8 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:598:0x07c6 A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v16 */
    /* JADX WARN: Type inference failed for: r0v20 */
    /* JADX WARN: Type inference failed for: r0v22 */
    /* JADX WARN: Type inference failed for: r0v23 */
    /* JADX WARN: Type inference failed for: r0v88 */
    /* JADX WARN: Type inference failed for: r0v89 */
    /* JADX WARN: Type inference failed for: r0v90 */
    /* JADX WARN: Type inference failed for: r0v91 */
    /* JADX WARN: Type inference failed for: r0v92 */
    /* JADX WARN: Type inference failed for: r0v93 */
    /* JADX WARN: Type inference failed for: r0v94 */
    /* JADX WARN: Type inference failed for: r0v95 */
    /* JADX WARN: Type inference failed for: r0v96 */
    /* JADX WARN: Type inference failed for: r11v0 */
    /* JADX WARN: Type inference failed for: r11v2 */
    /* JADX WARN: Type inference failed for: r12v10 */
    /* JADX WARN: Type inference failed for: r12v12 */
    /* JADX WARN: Type inference failed for: r12v2 */
    /* JADX WARN: Type inference failed for: r12v21 */
    /* JADX WARN: Type inference failed for: r12v24 */
    /* JADX WARN: Type inference failed for: r12v3 */
    /* JADX WARN: Type inference failed for: r12v37 */
    /* JADX WARN: Type inference failed for: r12v38 */
    /* JADX WARN: Type inference failed for: r12v7 */
    /* JADX WARN: Type inference failed for: r12v8 */
    /* JADX WARN: Type inference failed for: r13v8 */
    /* JADX WARN: Type inference failed for: r15v6, types: [int] */
    /* JADX WARN: Type inference failed for: r17v0 */
    /* JADX WARN: Type inference failed for: r17v1 */
    /* JADX WARN: Type inference failed for: r17v2 */
    /* JADX WARN: Type inference failed for: r22v0 */
    /* JADX WARN: Type inference failed for: r22v1 */
    /* JADX WARN: Type inference failed for: r22v2 */
    /* JADX WARN: Type inference failed for: r26v1 */
    /* JADX WARN: Type inference failed for: r26v15 */
    /* JADX WARN: Type inference failed for: r26v16 */
    /* JADX WARN: Type inference failed for: r26v2 */
    /* JADX WARN: Type inference failed for: r26v3 */
    /* JADX WARN: Type inference failed for: r26v4 */
    /* JADX WARN: Type inference failed for: r26v5 */
    /* JADX WARN: Type inference failed for: r26v6 */
    /* JADX WARN: Type inference failed for: r26v7 */
    /* JADX WARN: Type inference failed for: r26v8 */
    /* JADX WARN: Type inference failed for: r29v0, types: [g0.e, g0.f, g0.j] */
    /* JADX WARN: Type inference failed for: r3v19 */
    /* JADX WARN: Type inference failed for: r3v33, types: [int] */
    /* JADX WARN: Type inference failed for: r4v67, types: [int] */
    /* JADX WARN: Type inference failed for: r5v8 */
    /* JADX WARN: Type inference failed for: r7v10, types: [boolean] */
    /* JADX WARN: Type inference failed for: r7v12 */
    /* JADX WARN: Type inference failed for: r7v58, types: [int] */
    /* JADX WARN: Type inference failed for: r7v9 */
    @Override // g0.j
    public final void N() {
        int i6;
        ?? r22;
        d dVar;
        int i10;
        int i11;
        int i12;
        int i13;
        d dVar2;
        boolean z2;
        boolean z3;
        char c3;
        boolean z9;
        int i14;
        int i15;
        boolean zS;
        ?? r12;
        int i16;
        boolean z10;
        boolean z11;
        int i17;
        boolean z12;
        boolean[] zArr;
        ?? r26;
        int i18;
        boolean z13;
        int iMax;
        ?? r10;
        ?? r17;
        boolean z14;
        int iMax2;
        ?? r11;
        boolean z15;
        boolean z16;
        ?? r13;
        ?? r14;
        int i19;
        boolean z17;
        boolean z18;
        ?? r15;
        int i20;
        int iMax3;
        int iMax4;
        int iMax5;
        int iMax6;
        boolean zS2;
        int size;
        int i21;
        boolean z19;
        ?? r16;
        e eVar;
        boolean z20;
        boolean z21;
        int i22;
        WeakReference weakReference;
        d dVar3;
        WeakReference weakReference2;
        WeakReference weakReference3;
        WeakReference weakReference4;
        d dVar4;
        e eVar2;
        int i23;
        int i24;
        int i25;
        m mVar;
        m mVar2;
        boolean z22;
        int iB;
        int iB2;
        m mVar3;
        m mVar4;
        int i26;
        int iO;
        int i27;
        int i28;
        int[] iArr;
        this.X = 0;
        this.Y = 0;
        this.D0 = false;
        this.E0 = false;
        int size2 = this.f11421p0.size();
        int iMax7 = Math.max(0, o());
        int iMax8 = Math.max(0, i());
        int[] iArr2 = this.f11392o0;
        int i29 = iArr2[1];
        int i30 = iArr2[0];
        int i31 = this.f11405s0;
        d dVar5 = this.I;
        d dVar6 = this.H;
        if (i31 == 0 && zn.a.o(this.C0, 1)) {
            androidx.constraintlayout.widget.e eVar3 = this.f11406t0;
            int i32 = iArr2[0];
            int i33 = iArr2[1];
            B();
            ArrayList arrayList = this.f11421p0;
            int size3 = arrayList.size();
            for (int i34 = 0; i34 < size3; i34++) {
                ((e) arrayList.get(i34)).B();
            }
            boolean z23 = this.f11407u0;
            if (i32 == 1) {
                F(0, o());
            } else {
                dVar6.i(0);
                this.X = 0;
            }
            int i35 = 0;
            boolean z24 = false;
            boolean z25 = false;
            while (i35 < size3) {
                d dVar7 = dVar6;
                e eVar4 = (e) arrayList.get(i35);
                int i36 = iMax8;
                if (eVar4 instanceof g) {
                    g gVar = (g) eVar4;
                    iArr = iArr2;
                    if (gVar.f11417t0 == 1) {
                        int i37 = gVar.f11414q0;
                        if (i37 != -1) {
                            gVar.N(i37);
                        } else if (gVar.f11415r0 != -1 && y()) {
                            gVar.N(o() - gVar.f11415r0);
                        } else if (y()) {
                            gVar.N((int) ((gVar.f11413p0 * o()) + 0.5f));
                        }
                        z24 = true;
                    }
                } else {
                    iArr = iArr2;
                    if ((eVar4 instanceof a) && ((a) eVar4).P() == 0) {
                        z25 = true;
                    }
                }
                i35++;
                iMax8 = i36;
                dVar6 = dVar7;
                iArr2 = iArr;
            }
            i6 = iMax8;
            r22 = iArr2;
            dVar = dVar6;
            if (z24) {
                for (int i38 = 0; i38 < size3; i38++) {
                    e eVar5 = (e) arrayList.get(i38);
                    if (eVar5 instanceof g) {
                        g gVar2 = (g) eVar5;
                        if (gVar2.f11417t0 == 1) {
                            uh.a.J(0, gVar2, eVar3, z23);
                        }
                    }
                }
            }
            uh.a.J(0, this, eVar3, z23);
            if (z25) {
                for (int i39 = 0; i39 < size3; i39++) {
                    e eVar6 = (e) arrayList.get(i39);
                    if (eVar6 instanceof a) {
                        a aVar = (a) eVar6;
                        if (aVar.P() == 0 && aVar.O()) {
                            uh.a.J(1, aVar, eVar3, z23);
                        }
                    }
                }
            }
            if (i33 == 1) {
                G(0, i());
            } else {
                dVar5.i(0);
                this.Y = 0;
            }
            boolean z26 = false;
            boolean z27 = false;
            for (int i40 = 0; i40 < size3; i40++) {
                e eVar7 = (e) arrayList.get(i40);
                if (eVar7 instanceof g) {
                    g gVar3 = (g) eVar7;
                    if (gVar3.f11417t0 == 0) {
                        int i41 = gVar3.f11414q0;
                        if (i41 != -1) {
                            gVar3.N(i41);
                        } else if (gVar3.f11415r0 != -1 && z()) {
                            gVar3.N(i() - gVar3.f11415r0);
                        } else if (z()) {
                            gVar3.N((int) ((gVar3.f11413p0 * i()) + 0.5f));
                        }
                        z26 = true;
                    }
                } else if ((eVar7 instanceof a) && ((a) eVar7).P() == 1) {
                    z27 = true;
                }
            }
            if (z26) {
                for (int i42 = 0; i42 < size3; i42++) {
                    e eVar8 = (e) arrayList.get(i42);
                    if (eVar8 instanceof g) {
                        g gVar4 = (g) eVar8;
                        if (gVar4.f11417t0 == 0) {
                            uh.a.q0(1, gVar4, eVar3);
                        }
                    }
                }
            }
            uh.a.q0(0, this, eVar3);
            if (z27) {
                for (int i43 = 0; i43 < size3; i43++) {
                    e eVar9 = (e) arrayList.get(i43);
                    if (eVar9 instanceof a) {
                        a aVar2 = (a) eVar9;
                        if (aVar2.P() == 1 && aVar2.O()) {
                            uh.a.q0(1, aVar2, eVar3);
                        }
                    }
                }
            }
            for (int i44 = 0; i44 < size3; i44++) {
                e eVar10 = (e) arrayList.get(i44);
                if (eVar10.x() && uh.a.h(eVar10)) {
                    R(eVar10, eVar3, uh.a.f24091j);
                    if (!(eVar10 instanceof g)) {
                        uh.a.J(0, eVar10, eVar3, z23);
                        uh.a.q0(0, eVar10, eVar3);
                    } else if (((g) eVar10).f11417t0 == 0) {
                        uh.a.q0(0, eVar10, eVar3);
                    } else {
                        uh.a.J(0, eVar10, eVar3, z23);
                    }
                }
            }
            for (int i45 = 0; i45 < size2; i45++) {
                e eVar11 = (e) this.f11421p0.get(i45);
                if (eVar11.x() && !(eVar11 instanceof g) && !(eVar11 instanceof a)) {
                    if (!(eVar11.h(0) == 3 && eVar11.f11395r != 1 && eVar11.h(1) == 3 && eVar11.f11396s != 1)) {
                        R(eVar11, this.f11406t0, new h0.b());
                    }
                }
            }
        } else {
            i6 = iMax8;
            r22 = iArr2;
            dVar = dVar6;
        }
        e0.d dVar8 = this.f11408v0;
        if (size2 > 2 && ((i30 == 2 || i29 == 2) && zn.a.o(this.C0, 1024))) {
            androidx.constraintlayout.widget.e eVar12 = this.f11406t0;
            ArrayList arrayList2 = this.f11421p0;
            int size4 = arrayList2.size();
            int i46 = 0;
            while (true) {
                if (i46 >= size4) {
                    int i47 = 0;
                    ArrayList arrayList3 = null;
                    ArrayList<i> arrayList4 = null;
                    ArrayList arrayList5 = null;
                    ArrayList<i> arrayList6 = null;
                    ArrayList arrayList7 = null;
                    ArrayList arrayList8 = null;
                    while (i47 < size4) {
                        d dVar9 = dVar5;
                        e eVar13 = (e) arrayList2.get(i47);
                        int i48 = size2;
                        ?? r18 = r22[0];
                        int i49 = i29;
                        ?? r19 = r22[1];
                        int i50 = iMax7;
                        int[] iArr3 = eVar13.f11392o0;
                        int i51 = i30;
                        if (!k9.c.Z0(r18, r19, iArr3[0], iArr3[1])) {
                            R(eVar13, eVar12, this.K0);
                        }
                        boolean z28 = eVar13 instanceof g;
                        if (z28) {
                            g gVar5 = (g) eVar13;
                            if (gVar5.f11417t0 == 0) {
                                if (arrayList5 == null) {
                                    arrayList5 = new ArrayList();
                                }
                                arrayList5.add(gVar5);
                            }
                            if (gVar5.f11417t0 == 1) {
                                if (arrayList3 == null) {
                                    arrayList3 = new ArrayList();
                                }
                                arrayList3.add(gVar5);
                            }
                        }
                        if (eVar13 instanceof i) {
                            if (eVar13 instanceof a) {
                                a aVar3 = (a) eVar13;
                                if (aVar3.P() == 0) {
                                    if (arrayList4 == null) {
                                        arrayList4 = new ArrayList();
                                    }
                                    arrayList4.add(aVar3);
                                }
                                if (aVar3.P() == 1) {
                                    if (arrayList6 == null) {
                                        arrayList6 = new ArrayList();
                                    }
                                    arrayList6.add(aVar3);
                                }
                            } else {
                                i iVar = (i) eVar13;
                                if (arrayList4 == null) {
                                    arrayList4 = new ArrayList();
                                }
                                arrayList4.add(iVar);
                                if (arrayList6 == null) {
                                    arrayList6 = new ArrayList();
                                }
                                arrayList6.add(iVar);
                            }
                        }
                        if (eVar13.H.f11360f == null && eVar13.J.f11360f == null && !z28 && !(eVar13 instanceof a)) {
                            if (arrayList7 == null) {
                                arrayList7 = new ArrayList();
                            }
                            arrayList7.add(eVar13);
                        }
                        if (eVar13.I.f11360f == null && eVar13.K.f11360f == null && eVar13.L.f11360f == null && !z28 && !(eVar13 instanceof a)) {
                            if (arrayList8 == null) {
                                arrayList8 = new ArrayList();
                            }
                            ArrayList arrayList9 = arrayList8;
                            arrayList9.add(eVar13);
                            arrayList8 = arrayList9;
                        }
                        i47++;
                        size2 = i48;
                        dVar5 = dVar9;
                        i29 = i49;
                        iMax7 = i50;
                        i30 = i51;
                    }
                    i23 = iMax7;
                    i11 = size2;
                    i24 = i29;
                    i25 = i30;
                    dVar2 = dVar5;
                    ArrayList<m> arrayList10 = new ArrayList();
                    if (arrayList3 != null) {
                        Iterator it = arrayList3.iterator();
                        while (it.hasNext()) {
                            k9.c.t((g) it.next(), 0, arrayList10, null);
                        }
                    }
                    m mVar5 = null;
                    int i52 = 0;
                    if (arrayList4 != null) {
                        for (i iVar2 : arrayList4) {
                            m mVarT = k9.c.t(iVar2, i52, arrayList10, mVar5);
                            iVar2.N(i52, mVarT, arrayList10);
                            mVarT.a(arrayList10);
                            mVar5 = null;
                            i52 = 0;
                        }
                    }
                    HashSet hashSet = g(c.LEFT).f11355a;
                    if (hashSet != null) {
                        Iterator it2 = hashSet.iterator();
                        while (it2.hasNext()) {
                            k9.c.t(((d) it2.next()).f11358d, 0, arrayList10, null);
                        }
                    }
                    HashSet hashSet2 = g(c.RIGHT).f11355a;
                    if (hashSet2 != null) {
                        Iterator it3 = hashSet2.iterator();
                        while (it3.hasNext()) {
                            k9.c.t(((d) it3.next()).f11358d, 0, arrayList10, null);
                        }
                    }
                    c cVar = c.CENTER;
                    HashSet hashSet3 = g(cVar).f11355a;
                    if (hashSet3 != null) {
                        Iterator it4 = hashSet3.iterator();
                        while (it4.hasNext()) {
                            k9.c.t(((d) it4.next()).f11358d, 0, arrayList10, null);
                        }
                    }
                    m mVar6 = null;
                    if (arrayList7 != null) {
                        Iterator it5 = arrayList7.iterator();
                        while (it5.hasNext()) {
                            k9.c.t((e) it5.next(), 0, arrayList10, null);
                        }
                    }
                    if (arrayList5 != null) {
                        Iterator it6 = arrayList5.iterator();
                        while (it6.hasNext()) {
                            k9.c.t((g) it6.next(), 1, arrayList10, null);
                        }
                    }
                    int i53 = 1;
                    if (arrayList6 != null) {
                        for (i iVar3 : arrayList6) {
                            m mVarT2 = k9.c.t(iVar3, i53, arrayList10, mVar6);
                            iVar3.N(i53, mVarT2, arrayList10);
                            mVarT2.a(arrayList10);
                            mVar6 = null;
                            i53 = 1;
                        }
                    }
                    HashSet hashSet4 = g(c.TOP).f11355a;
                    if (hashSet4 != null) {
                        Iterator it7 = hashSet4.iterator();
                        while (it7.hasNext()) {
                            k9.c.t(((d) it7.next()).f11358d, 1, arrayList10, null);
                        }
                    }
                    HashSet hashSet5 = g(c.BASELINE).f11355a;
                    if (hashSet5 != null) {
                        Iterator it8 = hashSet5.iterator();
                        while (it8.hasNext()) {
                            k9.c.t(((d) it8.next()).f11358d, 1, arrayList10, null);
                        }
                    }
                    HashSet hashSet6 = g(c.BOTTOM).f11355a;
                    if (hashSet6 != null) {
                        Iterator it9 = hashSet6.iterator();
                        while (it9.hasNext()) {
                            k9.c.t(((d) it9.next()).f11358d, 1, arrayList10, null);
                        }
                    }
                    HashSet hashSet7 = g(cVar).f11355a;
                    if (hashSet7 != null) {
                        Iterator it10 = hashSet7.iterator();
                        while (it10.hasNext()) {
                            k9.c.t(((d) it10.next()).f11358d, 1, arrayList10, null);
                        }
                    }
                    char c7 = 1;
                    if (arrayList8 != null) {
                        Iterator it11 = arrayList8.iterator();
                        while (it11.hasNext()) {
                            k9.c.t((e) it11.next(), 1, arrayList10, null);
                        }
                    }
                    int i54 = 0;
                    while (i54 < size4) {
                        e eVar14 = (e) arrayList2.get(i54);
                        int[] iArr4 = eVar14.f11392o0;
                        if (iArr4[0] == 3 && iArr4[c7] == 3) {
                            int i55 = eVar14.f11388m0;
                            int size5 = arrayList10.size();
                            int i56 = 0;
                            while (true) {
                                if (i56 >= size5) {
                                    mVar3 = null;
                                    break;
                                }
                                mVar3 = (m) arrayList10.get(i56);
                                if (i55 == mVar3.f12619b) {
                                    break;
                                } else {
                                    i56++;
                                }
                            }
                            int i57 = eVar14.f11390n0;
                            int size6 = arrayList10.size();
                            int i58 = 0;
                            while (true) {
                                if (i58 >= size6) {
                                    mVar4 = null;
                                    break;
                                }
                                mVar4 = (m) arrayList10.get(i58);
                                if (i57 == mVar4.f12619b) {
                                    break;
                                } else {
                                    i58++;
                                }
                            }
                            if (mVar3 != null && mVar4 != null) {
                                mVar3.c(0, mVar4);
                                mVar4.f12620c = 2;
                                arrayList10.remove(mVar3);
                            }
                        }
                        i54++;
                        c7 = 1;
                    }
                    if (arrayList10.size() <= 1) {
                        break;
                    }
                    int i59 = 0;
                    if (r22[0] == 2) {
                        int i60 = 0;
                        mVar = null;
                        for (m mVar7 : arrayList10) {
                            if (mVar7.f12620c != 1 && (iB2 = mVar7.b(dVar8, i59)) > i60) {
                                mVar = mVar7;
                                i60 = iB2;
                            }
                            i59 = 0;
                        }
                        if (mVar != null) {
                            I(1);
                            K(i60);
                        } else {
                            mVar = null;
                        }
                    } else {
                        mVar = null;
                    }
                    if (r22[1] == 2) {
                        int i61 = 0;
                        mVar2 = null;
                        for (m mVar8 : arrayList10) {
                            if (mVar8.f12620c != 0 && (iB = mVar8.b(dVar8, 1)) > i61) {
                                mVar2 = mVar8;
                                i61 = iB;
                            }
                        }
                        if (mVar2 != null) {
                            J(1);
                            H(i61);
                        } else {
                            mVar2 = null;
                        }
                    } else {
                        mVar2 = null;
                    }
                    if (mVar != null || mVar2 != null) {
                        z22 = true;
                        break;
                    }
                } else {
                    e eVar15 = (e) arrayList2.get(i46);
                    ?? r110 = r22[0];
                    ?? r20 = r22[1];
                    int[] iArr5 = eVar15.f11392o0;
                    if (k9.c.Z0(r110, r20, iArr5[0], iArr5[1])) {
                        i46++;
                    } else {
                        i23 = iMax7;
                        i11 = size2;
                        i24 = i29;
                        i25 = i30;
                        dVar2 = dVar5;
                    }
                }
                z22 = false;
                break;
            }
            if (z22) {
                i13 = i25;
                if (i13 == 2) {
                    i26 = i23;
                    if (i26 >= o() || i26 <= 0) {
                        iO = o();
                    } else {
                        K(i26);
                        this.D0 = true;
                    }
                    i12 = i24;
                    if (i12 == 2) {
                        i27 = i6;
                        if (i27 < i() || i27 <= 0) {
                            i28 = i();
                        } else {
                            H(i27);
                            this.E0 = true;
                        }
                        i6 = i28;
                        i10 = iO;
                        z2 = true;
                    } else {
                        i27 = i6;
                    }
                    i28 = i27;
                    i6 = i28;
                    i10 = iO;
                    z2 = true;
                } else {
                    i26 = i23;
                }
                iO = i26;
                i12 = i24;
                if (i12 == 2) {
                    i27 = i6;
                    if (i27 < i()) {
                    }
                    i28 = i();
                    i6 = i28;
                    i10 = iO;
                    z2 = true;
                } else {
                    i27 = i6;
                }
                i28 = i27;
                i6 = i28;
                i10 = iO;
                z2 = true;
            } else {
                i12 = i24;
                i10 = i23;
                i13 = i25;
            }
            if (!S(64) || S(128)) {
                z3 = true;
            } else {
                z3 = false;
            }
            dVar8.getClass();
            dVar8.f9151g = false;
            if (this.C0 == 0 && z3) {
                c3 = 1;
                dVar8.f9151g = true;
            } else {
                c3 = 1;
            }
            ArrayList arrayList11 = this.f11421p0;
            if (r22[0] != 2 || r22[c3] == 2) {
                z9 = true;
            } else {
                z9 = false;
            }
            this.f11411y0 = 0;
            this.f11412z0 = 0;
            i14 = i11;
            for (i15 = 0; i15 < i14; i15++) {
                eVar2 = (e) this.f11421p0.get(i15);
                if (eVar2 instanceof j) {
                    ((j) eVar2).N();
                }
            }
            zS = S(64);
            r12 = z2;
            i16 = 0;
            z10 = true;
            while (z10) {
                i17 = i16 + 1;
                try {
                    dVar8.t();
                    this.f11411y0 = 0;
                    this.f11412z0 = 0;
                    e(dVar8);
                    for (i22 = 0; i22 < i14; i22++) {
                        ((e) this.f11421p0.get(i22)).e(dVar8);
                    }
                    P(dVar8);
                    try {
                        weakReference = this.F0;
                        if (weakReference == null) {
                            try {
                                if (weakReference.get() != null) {
                                    dVar3 = dVar2;
                                    try {
                                        dVar2 = dVar3;
                                        dVar8.f(dVar8.k((d) this.F0.get()), dVar8.k(dVar3), 0, 5);
                                        this.F0 = null;
                                        weakReference2 = this.H0;
                                        if (weakReference2 != null && weakReference2.get() != null) {
                                            dVar8.f(dVar8.k(this.K), dVar8.k((d) this.H0.get()), 0, 5);
                                            this.H0 = null;
                                        }
                                        weakReference3 = this.G0;
                                        if (weakReference3 != null && weakReference3.get() != null) {
                                            dVar4 = dVar;
                                            try {
                                                dVar = dVar4;
                                                dVar8.f(dVar8.k((d) this.G0.get()), dVar8.k(dVar4), 0, 5);
                                                try {
                                                    this.G0 = null;
                                                } catch (Exception e3) {
                                                    e = e3;
                                                    z21 = true;
                                                    e.printStackTrace();
                                                    z12 = z21;
                                                    System.out.println("EXCEPTION : " + e);
                                                }
                                            } catch (Exception e10) {
                                                e = e10;
                                                dVar = dVar4;
                                                z21 = true;
                                                e.printStackTrace();
                                                z12 = z21;
                                                System.out.println("EXCEPTION : " + e);
                                                zArr = zn.a.f26456h;
                                                if (z12) {
                                                    zArr[2] = false;
                                                    zS2 = S(64);
                                                    M(dVar8, zS2);
                                                    size = this.f11421p0.size();
                                                    i21 = 0;
                                                    z19 = false;
                                                    r16 = r12;
                                                    while (i21 < size) {
                                                        int i62 = size;
                                                        eVar = (e) this.f11421p0.get(i21);
                                                        eVar.M(dVar8, zS2);
                                                        boolean z29 = zS2;
                                                        ?? r27 = r16;
                                                        if (eVar.f11377h == -1) {
                                                            z20 = true;
                                                        } else {
                                                            z20 = true;
                                                        }
                                                        if (z20) {
                                                            z19 = true;
                                                        }
                                                        i21++;
                                                        size = i62;
                                                        zS2 = z29;
                                                        r16 = r27 == true ? 1 : 0;
                                                        z19 = z19;
                                                    }
                                                    r26 = r16;
                                                    z13 = z19;
                                                } else {
                                                    r26 = r12 == true ? 1 : 0;
                                                    M(dVar8, zS);
                                                    for (i18 = 0; i18 < i14; i18++) {
                                                        ((e) this.f11421p0.get(i18)).M(dVar8, zS);
                                                    }
                                                    z13 = false;
                                                }
                                                if (z9) {
                                                    iMax3 = 0;
                                                    iMax4 = 0;
                                                    for (i20 = 0; i20 < i14; i20++) {
                                                        e eVar16 = (e) this.f11421p0.get(i20);
                                                        iMax3 = Math.max(iMax3, eVar16.o() + eVar16.X);
                                                        iMax4 = Math.max(iMax4, eVar16.i() + eVar16.Y);
                                                    }
                                                    iMax5 = Math.max(this.f11365a0, iMax3);
                                                    iMax6 = Math.max(this.f11367b0, iMax4);
                                                    z13 = z13;
                                                    r26 = r26;
                                                    if (i13 == 2) {
                                                        z13 = z13;
                                                        r26 = r26;
                                                        if (o() < iMax5) {
                                                            K(iMax5);
                                                            r22[0] = 2;
                                                            z13 = true;
                                                            r26 = 1;
                                                        }
                                                    }
                                                    if (i12 == 2) {
                                                        H(iMax6);
                                                        r22[1] = 2;
                                                        z13 = true;
                                                        r26 = 1;
                                                    }
                                                }
                                                iMax = Math.max(this.f11365a0, o());
                                                if (iMax > o()) {
                                                    K(iMax);
                                                    r10 = 1;
                                                    r22[0] = 1;
                                                    r17 = 1;
                                                    z14 = true;
                                                } else {
                                                    r10 = 1;
                                                    r17 = r26;
                                                    z14 = z13;
                                                }
                                                iMax2 = Math.max(this.f11367b0, i());
                                                if (iMax2 > i()) {
                                                    H(iMax2);
                                                    r22[r10] = r10;
                                                    ?? r21 = r10;
                                                    z15 = r21 == true ? 1 : 0;
                                                    r11 = r21;
                                                } else {
                                                    r11 = r17;
                                                    z15 = z14;
                                                }
                                                if (r11 == 0) {
                                                    r15 = r11;
                                                    r15 = r11;
                                                    z18 = z15;
                                                    z18 = z15;
                                                    if (r22[0] == 2) {
                                                        r15 = r11;
                                                        z18 = z15;
                                                        if (o() > i10) {
                                                            this.D0 = r10;
                                                            r22[0] = r10;
                                                            K(i10);
                                                            ?? r23 = r10;
                                                            z18 = r23 == true ? 1 : 0;
                                                            r15 = r23;
                                                        }
                                                    }
                                                    r13 = r15;
                                                    r13 = r15;
                                                    z16 = z18;
                                                    z16 = z18;
                                                    if (r22[r10] != 2) {
                                                    }
                                                    if (i17 > i19) {
                                                        z17 = false;
                                                    }
                                                    i16 = i17;
                                                    z10 = z17;
                                                    r12 = r14;
                                                } else {
                                                    r13 = r11;
                                                    z16 = z15;
                                                }
                                                r14 = r13;
                                                i19 = 8;
                                                z17 = z16;
                                                if (i17 > i19) {
                                                    z17 = false;
                                                }
                                                i16 = i17;
                                                z10 = z17;
                                                r12 = r14;
                                            }
                                        }
                                        weakReference4 = this.I0;
                                        if (weakReference4 == null && weakReference4.get() != null) {
                                            dVar8.f(dVar8.k(this.J), dVar8.k((d) this.I0.get()), 0, 5);
                                            this.I0 = null;
                                        }
                                        dVar8.p();
                                        z12 = true;
                                    } catch (Exception e11) {
                                        e = e11;
                                        dVar2 = dVar3;
                                        z21 = true;
                                        e.printStackTrace();
                                        z12 = z21;
                                        System.out.println("EXCEPTION : " + e);
                                        zArr = zn.a.f26456h;
                                        if (z12) {
                                            zArr[2] = false;
                                            zS2 = S(64);
                                            M(dVar8, zS2);
                                            size = this.f11421p0.size();
                                            i21 = 0;
                                            z19 = false;
                                            r16 = r12;
                                            while (i21 < size) {
                                                int i63 = size;
                                                eVar = (e) this.f11421p0.get(i21);
                                                eVar.M(dVar8, zS2);
                                                boolean z210 = zS2;
                                                ?? r28 = r16;
                                                if (eVar.f11377h == -1) {
                                                    z20 = true;
                                                } else {
                                                    z20 = true;
                                                }
                                                if (z20) {
                                                    z19 = true;
                                                }
                                                i21++;
                                                size = i63;
                                                zS2 = z210;
                                                r16 = r28 == true ? 1 : 0;
                                                z19 = z19;
                                            }
                                            r26 = r16;
                                            z13 = z19;
                                        } else {
                                            r26 = r12 == true ? 1 : 0;
                                            M(dVar8, zS);
                                            while (i18 < i14) {
                                                ((e) this.f11421p0.get(i18)).M(dVar8, zS);
                                            }
                                            z13 = false;
                                        }
                                        if (z9) {
                                            iMax3 = 0;
                                            iMax4 = 0;
                                            while (i20 < i14) {
                                                e eVar17 = (e) this.f11421p0.get(i20);
                                                iMax3 = Math.max(iMax3, eVar17.o() + eVar17.X);
                                                iMax4 = Math.max(iMax4, eVar17.i() + eVar17.Y);
                                            }
                                            iMax5 = Math.max(this.f11365a0, iMax3);
                                            iMax6 = Math.max(this.f11367b0, iMax4);
                                            z13 = z13;
                                            r26 = r26;
                                            if (i13 == 2) {
                                                z13 = z13;
                                                r26 = r26;
                                                if (o() < iMax5) {
                                                    K(iMax5);
                                                    r22[0] = 2;
                                                    z13 = true;
                                                    r26 = 1;
                                                }
                                            }
                                            if (i12 == 2) {
                                                H(iMax6);
                                                r22[1] = 2;
                                                z13 = true;
                                                r26 = 1;
                                            }
                                        }
                                        iMax = Math.max(this.f11365a0, o());
                                        if (iMax > o()) {
                                            K(iMax);
                                            r10 = 1;
                                            r22[0] = 1;
                                            r17 = 1;
                                            z14 = true;
                                        } else {
                                            r10 = 1;
                                            r17 = r26;
                                            z14 = z13;
                                        }
                                        iMax2 = Math.max(this.f11367b0, i());
                                        if (iMax2 > i()) {
                                            H(iMax2);
                                            r22[r10] = r10;
                                            ?? r24 = r10;
                                            z15 = r24 == true ? 1 : 0;
                                            r11 = r24;
                                        } else {
                                            r11 = r17;
                                            z15 = z14;
                                        }
                                        if (r11 == 0) {
                                            r15 = r11;
                                            r15 = r11;
                                            z18 = z15;
                                            z18 = z15;
                                            if (r22[0] == 2) {
                                                r15 = r11;
                                                z18 = z15;
                                                if (o() > i10) {
                                                    this.D0 = r10;
                                                    r22[0] = r10;
                                                    K(i10);
                                                    ?? r25 = r10;
                                                    z18 = r25 == true ? 1 : 0;
                                                    r15 = r25;
                                                }
                                            }
                                            r13 = r15;
                                            r13 = r15;
                                            z16 = z18;
                                            z16 = z18;
                                            if (r22[r10] != 2) {
                                            }
                                            if (i17 > i19) {
                                                z17 = false;
                                            }
                                            i16 = i17;
                                            z10 = z17;
                                            r12 = r14;
                                        } else {
                                            r13 = r11;
                                            z16 = z15;
                                        }
                                        r14 = r13;
                                        i19 = 8;
                                        z17 = z16;
                                        if (i17 > i19) {
                                            z17 = false;
                                        }
                                        i16 = i17;
                                        z10 = z17;
                                        r12 = r14;
                                    }
                                } else {
                                    weakReference2 = this.H0;
                                    if (weakReference2 != null) {
                                        dVar8.f(dVar8.k(this.K), dVar8.k((d) this.H0.get()), 0, 5);
                                        this.H0 = null;
                                    }
                                    weakReference3 = this.G0;
                                    if (weakReference3 != null) {
                                        dVar4 = dVar;
                                        dVar = dVar4;
                                        dVar8.f(dVar8.k((d) this.G0.get()), dVar8.k(dVar4), 0, 5);
                                        this.G0 = null;
                                    }
                                    weakReference4 = this.I0;
                                    if (weakReference4 == null) {
                                    }
                                    dVar8.p();
                                    z12 = true;
                                }
                            } catch (Exception e12) {
                                e = e12;
                            }
                        } else {
                            weakReference2 = this.H0;
                            if (weakReference2 != null) {
                                dVar8.f(dVar8.k(this.K), dVar8.k((d) this.H0.get()), 0, 5);
                                this.H0 = null;
                            }
                            weakReference3 = this.G0;
                            if (weakReference3 != null) {
                                dVar4 = dVar;
                                dVar = dVar4;
                                dVar8.f(dVar8.k((d) this.G0.get()), dVar8.k(dVar4), 0, 5);
                                this.G0 = null;
                            }
                            weakReference4 = this.I0;
                            if (weakReference4 == null) {
                            }
                            dVar8.p();
                            z12 = true;
                        }
                    } catch (Exception e13) {
                        e = e13;
                    }
                } catch (Exception e14) {
                    e = e14;
                    z21 = z10;
                }
                zArr = zn.a.f26456h;
                if (z12) {
                    zArr[2] = false;
                    zS2 = S(64);
                    M(dVar8, zS2);
                    size = this.f11421p0.size();
                    i21 = 0;
                    z19 = false;
                    r16 = r12;
                    while (i21 < size) {
                        int i64 = size;
                        eVar = (e) this.f11421p0.get(i21);
                        eVar.M(dVar8, zS2);
                        boolean z211 = zS2;
                        ?? r29 = r16;
                        if (eVar.f11377h == -1 || eVar.f11379i != -1) {
                            z20 = true;
                        } else {
                            z20 = false;
                        }
                        if (z20) {
                            z19 = true;
                        }
                        i21++;
                        size = i64;
                        zS2 = z211;
                        r16 = r29 == true ? 1 : 0;
                        z19 = z19;
                    }
                    r26 = r16;
                    z13 = z19;
                } else {
                    r26 = r12 == true ? 1 : 0;
                    M(dVar8, zS);
                    while (i18 < i14) {
                        ((e) this.f11421p0.get(i18)).M(dVar8, zS);
                    }
                    z13 = false;
                }
                if (z9 && i17 < 8 && zArr[2]) {
                    iMax3 = 0;
                    iMax4 = 0;
                    while (i20 < i14) {
                        e eVar18 = (e) this.f11421p0.get(i20);
                        iMax3 = Math.max(iMax3, eVar18.o() + eVar18.X);
                        iMax4 = Math.max(iMax4, eVar18.i() + eVar18.Y);
                    }
                    iMax5 = Math.max(this.f11365a0, iMax3);
                    iMax6 = Math.max(this.f11367b0, iMax4);
                    z13 = z13;
                    r26 = r26;
                    if (i13 == 2) {
                        z13 = z13;
                        r26 = r26;
                        if (o() < iMax5) {
                            K(iMax5);
                            r22[0] = 2;
                            z13 = true;
                            r26 = 1;
                        }
                    }
                    if (i12 == 2 && i() < iMax6) {
                        H(iMax6);
                        r22[1] = 2;
                        z13 = true;
                        r26 = 1;
                    }
                }
                iMax = Math.max(this.f11365a0, o());
                if (iMax > o()) {
                    K(iMax);
                    r10 = 1;
                    r22[0] = 1;
                    r17 = 1;
                    z14 = true;
                } else {
                    r10 = 1;
                    r17 = r26;
                    z14 = z13;
                }
                iMax2 = Math.max(this.f11367b0, i());
                if (iMax2 > i()) {
                    H(iMax2);
                    r22[r10] = r10;
                    ?? r210 = r10;
                    z15 = r210 == true ? 1 : 0;
                    r11 = r210;
                } else {
                    r11 = r17;
                    z15 = z14;
                }
                if (r11 == 0) {
                    r15 = r11;
                    r15 = r11;
                    z18 = z15;
                    z18 = z15;
                    if (r22[0] == 2 && i10 > 0) {
                        r15 = r11;
                        z18 = z15;
                        if (o() > i10) {
                            this.D0 = r10;
                            r22[0] = r10;
                            K(i10);
                            ?? r211 = r10;
                            z18 = r211 == true ? 1 : 0;
                            r15 = r211;
                        }
                    }
                    r13 = r15;
                    r13 = r15;
                    z16 = z18;
                    z16 = z18;
                    if (r22[r10] != 2 && i6 > 0) {
                        r13 = r15;
                        z16 = z18;
                        if (i() > i6) {
                            this.E0 = r10;
                            r22[r10] = r10;
                            H(i6);
                            i19 = 8;
                            r14 = 1;
                            z17 = true;
                        }
                    }
                    if (i17 > i19) {
                        z17 = false;
                    }
                    i16 = i17;
                    z10 = z17;
                    r12 = r14;
                } else {
                    r13 = r11;
                    z16 = z15;
                }
                r14 = r13;
                i19 = 8;
                z17 = z16;
                if (i17 > i19) {
                    z17 = false;
                }
                i16 = i17;
                z10 = z17;
                r12 = r14;
            }
            z11 = r12 == true ? 1 : 0;
            this.f11421p0 = arrayList11;
            if (z11) {
                r22[0] = i13;
                r22[1] = i12;
            }
            C(dVar8.f9156l);
        }
        i10 = iMax7;
        i11 = size2;
        i12 = i29;
        i13 = i30;
        dVar2 = dVar5;
        z2 = false;
        if (S(64)) {
            z3 = true;
        } else {
            z3 = true;
        }
        dVar8.getClass();
        dVar8.f9151g = false;
        if (this.C0 == 0) {
            c3 = 1;
        } else {
            c3 = 1;
        }
        ArrayList arrayList12 = this.f11421p0;
        if (r22[0] != 2) {
            z9 = true;
        } else {
            z9 = true;
        }
        this.f11411y0 = 0;
        this.f11412z0 = 0;
        i14 = i11;
        while (i15 < i14) {
            eVar2 = (e) this.f11421p0.get(i15);
            if (eVar2 instanceof j) {
                ((j) eVar2).N();
            }
        }
        zS = S(64);
        r12 = z2;
        i16 = 0;
        z10 = true;
        while (z10) {
            i17 = i16 + 1;
            dVar8.t();
            this.f11411y0 = 0;
            this.f11412z0 = 0;
            e(dVar8);
            while (i22 < i14) {
                ((e) this.f11421p0.get(i22)).e(dVar8);
            }
            P(dVar8);
            weakReference = this.F0;
            if (weakReference == null) {
                weakReference2 = this.H0;
                if (weakReference2 != null) {
                    dVar8.f(dVar8.k(this.K), dVar8.k((d) this.H0.get()), 0, 5);
                    this.H0 = null;
                }
                weakReference3 = this.G0;
                if (weakReference3 != null) {
                    dVar4 = dVar;
                    dVar = dVar4;
                    dVar8.f(dVar8.k((d) this.G0.get()), dVar8.k(dVar4), 0, 5);
                    this.G0 = null;
                }
                weakReference4 = this.I0;
                if (weakReference4 == null) {
                }
                dVar8.p();
                z12 = true;
            } else if (weakReference.get() != null) {
                dVar3 = dVar2;
                dVar2 = dVar3;
                dVar8.f(dVar8.k((d) this.F0.get()), dVar8.k(dVar3), 0, 5);
                this.F0 = null;
                weakReference2 = this.H0;
                if (weakReference2 != null) {
                    dVar8.f(dVar8.k(this.K), dVar8.k((d) this.H0.get()), 0, 5);
                    this.H0 = null;
                }
                weakReference3 = this.G0;
                if (weakReference3 != null) {
                    dVar4 = dVar;
                    dVar = dVar4;
                    dVar8.f(dVar8.k((d) this.G0.get()), dVar8.k(dVar4), 0, 5);
                    this.G0 = null;
                }
                weakReference4 = this.I0;
                if (weakReference4 == null) {
                }
                dVar8.p();
                z12 = true;
            } else {
                weakReference2 = this.H0;
                if (weakReference2 != null) {
                    dVar8.f(dVar8.k(this.K), dVar8.k((d) this.H0.get()), 0, 5);
                    this.H0 = null;
                }
                weakReference3 = this.G0;
                if (weakReference3 != null) {
                    dVar4 = dVar;
                    dVar = dVar4;
                    dVar8.f(dVar8.k((d) this.G0.get()), dVar8.k(dVar4), 0, 5);
                    this.G0 = null;
                }
                weakReference4 = this.I0;
                if (weakReference4 == null) {
                }
                dVar8.p();
                z12 = true;
            }
            zArr = zn.a.f26456h;
            if (z12) {
                zArr[2] = false;
                zS2 = S(64);
                M(dVar8, zS2);
                size = this.f11421p0.size();
                i21 = 0;
                z19 = false;
                r16 = r12;
                while (i21 < size) {
                    int i65 = size;
                    eVar = (e) this.f11421p0.get(i21);
                    eVar.M(dVar8, zS2);
                    boolean z212 = zS2;
                    ?? r212 = r16;
                    if (eVar.f11377h == -1) {
                        z20 = true;
                    } else {
                        z20 = true;
                    }
                    if (z20) {
                        z19 = true;
                    }
                    i21++;
                    size = i65;
                    zS2 = z212;
                    r16 = r212 == true ? 1 : 0;
                    z19 = z19;
                }
                r26 = r16;
                z13 = z19;
            } else {
                r26 = r12 == true ? 1 : 0;
                M(dVar8, zS);
                while (i18 < i14) {
                    ((e) this.f11421p0.get(i18)).M(dVar8, zS);
                }
                z13 = false;
            }
            if (z9) {
                iMax3 = 0;
                iMax4 = 0;
                while (i20 < i14) {
                    e eVar19 = (e) this.f11421p0.get(i20);
                    iMax3 = Math.max(iMax3, eVar19.o() + eVar19.X);
                    iMax4 = Math.max(iMax4, eVar19.i() + eVar19.Y);
                }
                iMax5 = Math.max(this.f11365a0, iMax3);
                iMax6 = Math.max(this.f11367b0, iMax4);
                z13 = z13;
                r26 = r26;
                if (i13 == 2) {
                    z13 = z13;
                    r26 = r26;
                    if (o() < iMax5) {
                        K(iMax5);
                        r22[0] = 2;
                        z13 = true;
                        r26 = 1;
                    }
                }
                if (i12 == 2) {
                    H(iMax6);
                    r22[1] = 2;
                    z13 = true;
                    r26 = 1;
                }
            }
            iMax = Math.max(this.f11365a0, o());
            if (iMax > o()) {
                K(iMax);
                r10 = 1;
                r22[0] = 1;
                r17 = 1;
                z14 = true;
            } else {
                r10 = 1;
                r17 = r26;
                z14 = z13;
            }
            iMax2 = Math.max(this.f11367b0, i());
            if (iMax2 > i()) {
                H(iMax2);
                r22[r10] = r10;
                ?? r213 = r10;
                z15 = r213 == true ? 1 : 0;
                r11 = r213;
            } else {
                r11 = r17;
                z15 = z14;
            }
            if (r11 == 0) {
                r15 = r11;
                r15 = r11;
                z18 = z15;
                z18 = z15;
                if (r22[0] == 2) {
                    r15 = r11;
                    z18 = z15;
                    if (o() > i10) {
                        this.D0 = r10;
                        r22[0] = r10;
                        K(i10);
                        ?? r214 = r10;
                        z18 = r214 == true ? 1 : 0;
                        r15 = r214;
                    }
                }
                r13 = r15;
                r13 = r15;
                z16 = z18;
                z16 = z18;
                if (r22[r10] != 2) {
                }
                if (i17 > i19) {
                    z17 = false;
                }
                i16 = i17;
                z10 = z17;
                r12 = r14;
            } else {
                r13 = r11;
                z16 = z15;
            }
            r14 = r13;
            i19 = 8;
            z17 = z16;
            if (i17 > i19) {
                z17 = false;
            }
            i16 = i17;
            z10 = z17;
            r12 = r14;
        }
        z11 = r12 == true ? 1 : 0;
        this.f11421p0 = arrayList12;
        if (z11) {
            r22[0] = i13;
            r22[1] = i12;
        }
        C(dVar8.f9156l);
    }

    public final void O(int i6, e eVar) {
        if (i6 == 0) {
            int i10 = this.f11411y0 + 1;
            b[] bVarArr = this.B0;
            if (i10 >= bVarArr.length) {
                this.B0 = (b[]) Arrays.copyOf(bVarArr, bVarArr.length * 2);
            }
            b[] bVarArr2 = this.B0;
            int i11 = this.f11411y0;
            bVarArr2[i11] = new b(eVar, 0, this.f11407u0);
            this.f11411y0 = i11 + 1;
            return;
        }
        if (i6 == 1) {
            int i12 = this.f11412z0 + 1;
            b[] bVarArr3 = this.A0;
            if (i12 >= bVarArr3.length) {
                this.A0 = (b[]) Arrays.copyOf(bVarArr3, bVarArr3.length * 2);
            }
            b[] bVarArr4 = this.A0;
            int i13 = this.f11412z0;
            bVarArr4[i13] = new b(eVar, 1, this.f11407u0);
            this.f11412z0 = i13 + 1;
        }
    }

    public final void P(e0.d dVar) {
        boolean zS = S(64);
        b(dVar, zS);
        int size = this.f11421p0.size();
        boolean z2 = false;
        for (int i6 = 0; i6 < size; i6++) {
            e eVar = (e) this.f11421p0.get(i6);
            boolean[] zArr = eVar.R;
            zArr[0] = false;
            zArr[1] = false;
            if (eVar instanceof a) {
                z2 = true;
            }
        }
        if (z2) {
            for (int i10 = 0; i10 < size; i10++) {
                e eVar2 = (e) this.f11421p0.get(i10);
                if (eVar2 instanceof a) {
                    a aVar = (a) eVar2;
                    for (int i11 = 0; i11 < aVar.f11420q0; i11++) {
                        e eVar3 = aVar.f11419p0[i11];
                        if (aVar.f11326s0 || eVar3.c()) {
                            int i12 = aVar.f11325r0;
                            if (i12 == 0 || i12 == 1) {
                                eVar3.R[0] = true;
                            } else if (i12 == 2 || i12 == 3) {
                                eVar3.R[1] = true;
                            }
                        }
                    }
                }
            }
        }
        HashSet hashSet = this.J0;
        hashSet.clear();
        for (int i13 = 0; i13 < size; i13++) {
            e eVar4 = (e) this.f11421p0.get(i13);
            eVar4.getClass();
            if (eVar4 instanceof g) {
                eVar4.b(dVar, zS);
            }
        }
        while (hashSet.size() > 0) {
            int size2 = hashSet.size();
            Iterator it = hashSet.iterator();
            if (it.hasNext()) {
                com.honeyspace.ui.common.parser.a.w((e) it.next());
                throw null;
            }
            if (size2 == hashSet.size()) {
                Iterator it2 = hashSet.iterator();
                while (it2.hasNext()) {
                    ((e) it2.next()).b(dVar, zS);
                }
                hashSet.clear();
            }
        }
        if (e0.d.f9143p) {
            HashSet<e> hashSet2 = new HashSet();
            for (int i14 = 0; i14 < size; i14++) {
                e eVar5 = (e) this.f11421p0.get(i14);
                eVar5.getClass();
                if (!(eVar5 instanceof g)) {
                    hashSet2.add(eVar5);
                }
            }
            a(this, dVar, hashSet2, this.f11392o0[0] == 2 ? 0 : 1, false);
            for (e eVar6 : hashSet2) {
                zn.a.h(this, dVar, eVar6);
                eVar6.b(dVar, zS);
            }
        } else {
            for (int i15 = 0; i15 < size; i15++) {
                e eVar7 = (e) this.f11421p0.get(i15);
                if (eVar7 instanceof f) {
                    int[] iArr = eVar7.f11392o0;
                    int i16 = iArr[0];
                    int i17 = iArr[1];
                    if (i16 == 2) {
                        eVar7.I(1);
                    }
                    if (i17 == 2) {
                        eVar7.J(1);
                    }
                    eVar7.b(dVar, zS);
                    if (i16 == 2) {
                        eVar7.I(i16);
                    }
                    if (i17 == 2) {
                        eVar7.J(i17);
                    }
                } else {
                    zn.a.h(this, dVar, eVar7);
                    if (!(eVar7 instanceof g)) {
                        eVar7.b(dVar, zS);
                    }
                }
            }
        }
        if (this.f11411y0 > 0) {
            k9.a.c(this, dVar, null, 0);
        }
        if (this.f11412z0 > 0) {
            k9.a.c(this, dVar, null, 1);
        }
    }

    /* JADX WARN: Code duplicated, block: B:32:0x009c  */
    public final boolean Q(int i6, boolean z2) {
        boolean z3;
        boolean z9 = true;
        boolean z10 = z2 & true;
        h0.e eVar = this.f11404r0;
        f fVar = (f) eVar.f12592c;
        int iH = fVar.h(0);
        int iH2 = fVar.h(1);
        int iP = fVar.p();
        int iQ = fVar.q();
        Serializable serializable = eVar.f12594e;
        if (z10 && (iH == 2 || iH2 == 2)) {
            for (n nVar : (ArrayList) serializable) {
                if (nVar.f12628f == i6 && !nVar.k()) {
                    z10 = false;
                    break;
                }
            }
            if (i6 == 0) {
                if (z10 && iH == 2) {
                    fVar.I(1);
                    fVar.K(eVar.d(fVar, 0));
                    fVar.f11370d.f12627e.d(fVar.o());
                }
            } else if (z10 && iH2 == 2) {
                fVar.J(1);
                fVar.H(eVar.d(fVar, 1));
                fVar.f11372e.f12627e.d(fVar.i());
            }
        }
        int[] iArr = fVar.f11392o0;
        if (i6 == 0) {
            int i10 = iArr[0];
            if (i10 == 1 || i10 == 4) {
                int iO = fVar.o() + iP;
                fVar.f11370d.f12631i.d(iO);
                fVar.f11370d.f12627e.d(iO - iP);
                z3 = true;
            } else {
                z3 = false;
            }
        } else {
            int i11 = iArr[1];
            if (i11 == 1 || i11 == 4) {
                int i12 = fVar.i() + iQ;
                fVar.f11372e.f12631i.d(i12);
                fVar.f11372e.f12627e.d(i12 - iQ);
                z3 = true;
            } else {
                z3 = false;
            }
        }
        eVar.i();
        ArrayList<n> arrayList = (ArrayList) serializable;
        for (n nVar2 : arrayList) {
            if (nVar2.f12628f == i6 && (nVar2.f12624b != fVar || nVar2.f12629g)) {
                nVar2.e();
            }
        }
        for (n nVar3 : arrayList) {
            if (nVar3.f12628f == i6 && (z3 || nVar3.f12624b != fVar)) {
                if (!nVar3.f12630h.f12608j || !nVar3.f12631i.f12608j || (!(nVar3 instanceof h0.c) && !nVar3.f12627e.f12608j)) {
                    z9 = false;
                    break;
                }
            }
        }
        fVar.I(iH);
        fVar.J(iH2);
        return z9;
    }

    public final boolean S(int i6) {
        return (this.C0 & i6) == i6;
    }

    @Override // g0.e
    public final void l(StringBuilder sb2) {
        sb2.append(this.f11381j + ":{\n");
        StringBuilder sb3 = new StringBuilder("  actualWidth:");
        sb3.append(this.T);
        sb2.append(sb3.toString());
        sb2.append(ParserConstants.NEW_LINE);
        sb2.append("  actualHeight:" + this.U);
        sb2.append(ParserConstants.NEW_LINE);
        Iterator it = this.f11421p0.iterator();
        while (it.hasNext()) {
            ((e) it.next()).l(sb2);
            sb2.append(",\n");
        }
        sb2.append("}");
    }
}
