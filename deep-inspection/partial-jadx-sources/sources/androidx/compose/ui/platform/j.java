package androidx.compose.ui.platform;

import hc.h0;
import java.io.Serializable;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class j extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1452e = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f1453h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f1454i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Serializable f1455j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(h0 h0Var, ArrayList arrayList, boolean z2) {
        super(0);
        this.f1454i = h0Var;
        this.f1455j = arrayList;
        this.f1453h = z2;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final /* bridge */ /* synthetic */ Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        switch (this.f1452e) {
            case 0:
                m2invoke();
                break;
            default:
                m2invoke();
                break;
        }
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:46:0x0114  */
    /* JADX WARN: Code duplicated, block: B:51:0x012d  */
    /* JADX WARN: Code duplicated, block: B:56:0x0135  */
    /* JADX WARN: Code duplicated, block: B:59:0x0144  */
    /* JADX WARN: Code duplicated, block: B:75:0x006e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:77:0x002d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:84:0x0130 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:88:? A[LOOP:2: B:44:0x010e->B:88:?, LOOP_END, SYNTHETIC] */
    /*  JADX ERROR: JadxRuntimeException in pass: LoopRegionVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r9v4 java.lang.Object, still in use, count: 2, list:
          (r9v4 java.lang.Object) from 0x006a: PHI (r9 I:??) = (r9v1 java.lang.Object), (r9v4 java.lang.Object) binds: [B:20:0x0069, B:79:0x006a] A[DONT_GENERATE, DONT_INLINE]
          (r9v4 java.lang.Object) from 0x004f: CHECK_CAST (fc.i) (r9v4 java.lang.Object)
        	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
        	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
        	at jadx.core.utils.InsnRemover.unbindInsn(InsnRemover.java:93)
        	at jadx.core.dex.visitors.regions.TernaryMod.makeTernaryInsn(TernaryMod.java:132)
        	at jadx.core.dex.visitors.regions.TernaryMod.processRegion(TernaryMod.java:67)
        	at jadx.core.dex.visitors.regions.TernaryMod.enterRegion(TernaryMod.java:50)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:96)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:27)
        	at jadx.core.dex.visitors.regions.TernaryMod.process(TernaryMod.java:36)
        	at jadx.core.dex.visitors.regions.IfRegionVisitor.process(IfRegionVisitor.java:44)
        	at jadx.core.dex.visitors.regions.IfRegionVisitor.processIfRequested(IfRegionVisitor.java:36)
        	at jadx.core.dex.visitors.regions.LoopRegionVisitor.visit(LoopRegionVisitor.java:56)
        */
    /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
    public final void m2invoke() {
        /*
            Method dump skipped, instruction units count: 526
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.compose.ui.platform.j.m2invoke():void");
    }
}
