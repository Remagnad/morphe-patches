package eb;

import android.view.View;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchOperable;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderCellLayout;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class j implements hb.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f9407a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ LogTag f9408b;

    public /* synthetic */ j(LogTag logTag, int i6) {
        this.f9407a = i6;
        this.f9408b = logTag;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void a(cb.n nVar, boolean z2, boolean z3) {
        View viewD;
        FastRecyclerViewModel fastRecyclerViewModel;
        switch (this.f9407a) {
            case 0:
                return;
            default:
                m2 m2Var = (m2) this.f9408b;
                m2Var.r();
                IconItem iconItemD = nVar.d();
                int iE = nVar.e();
                boolean zG = nVar.g();
                hb.i0 i0Var = m2Var.f9458e;
                cb.n nVarL = i0Var.l(iE, iconItemD, zG, false);
                if (nVarL == null) {
                    return;
                }
                m2Var.f9468q.add(nVarL);
                int iE2 = nVar.e();
                int i6 = m2Var.f9473v;
                int i10 = iE2 / i6;
                ArrayList arrayList = m2Var.f9467p;
                if (uh.a.F(arrayList) < i10) {
                    m2Var.notifyAddEmptyViewHolder(i10);
                }
                OpenFolderCellLayout openFolderCellLayout = ((bb.i) arrayList.get(i10)).f3692e;
                r2 r2Var = m2Var.f9470s;
                if (r2Var == null) {
                    gi.k.Z("iconInflater");
                    throw null;
                }
                if (nVarL instanceof cb.j) {
                    viewD = r2Var.b((cb.j) nVarL);
                } else if (nVarL instanceof cb.k) {
                    viewD = r2Var.c((cb.k) nVarL);
                } else {
                    viewD = nVarL instanceof cb.l ? r2Var.d((cb.l) nVarL) : r2Var.a(nVarL);
                }
                int iE3 = nVarL.e() % i6;
                if (z2) {
                    openFolderCellLayout.getOccupied().markCells(iE3 % openFolderCellLayout.getCellX(), iE3 / openFolderCellLayout.getCellX(), 1, 1, false);
                }
                openFolderCellLayout.addItem(viewD, iE3);
                if (!i0Var.r0() && (viewD instanceof UniversalSwitchOperable)) {
                    m2Var.s((UniversalSwitchOperable) viewD, nVarL);
                }
                LogTagBuildersKt.info(openFolderCellLayout, "addItem " + nVarL.d().getLabel() + " " + nVarL.e() + " " + i0Var.d0());
                if (!z3 || (fastRecyclerViewModel = m2Var.f9459h) == null) {
                    return;
                }
                fastRecyclerViewModel.moveToPageImmediately(i10);
                return;
        }
    }

    /*  JADX ERROR: JadxRuntimeException in pass: SwitchBreakVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r4v5 java.lang.Object, still in use, count: 2, list:
          (r4v5 java.lang.Object) from 0x006e: PHI (r4 I:??) = (r4v1 java.lang.Object), (r4v5 java.lang.Object) binds: [B:30:0x006d, B:47:0x006e] A[DONT_GENERATE, DONT_INLINE]
          (r4v5 java.lang.Object) from 0x0053: CHECK_CAST (cb.n) (r4v5 java.lang.Object)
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
        	at jadx.core.dex.visitors.regions.SwitchBreakVisitor.visit(SwitchBreakVisitor.java:47)
        */
    public final void b(java.util.List r8, boolean r9, um.a r10) {
        /*
            r7 = this;
            int r0 = r7.f9407a
            java.lang.String r1 = "items"
            switch(r0) {
                case 0: goto L8;
                default: goto L7;
            }
        L7:
            goto Lc
        L8:
            gi.k.m(r8, r1)
            return
        Lc:
            gi.k.m(r8, r1)
            com.honeyspace.common.log.LogTag r7 = r7.f9408b
            eb.m2 r7 = (eb.m2) r7
            android.animation.AnimatorSet r0 = r7.f9471t
            r1 = 1
            r2 = 0
            if (r0 == 0) goto L21
            boolean r0 = r0.isRunning()
            if (r0 != r1) goto L21
            r0 = r1
            goto L22
        L21:
            r0 = r2
        L22:
            if (r0 == 0) goto L2b
            android.animation.AnimatorSet r0 = r7.f9471t
            if (r0 == 0) goto L2b
            r0.cancel()
        L2b:
            if (r9 == 0) goto L9f
            android.animation.AnimatorSet r9 = new android.animation.AnimatorSet
            r9.<init>()
            java.util.Iterator r8 = r8.iterator()
        L36:
            boolean r0 = r8.hasNext()
            if (r0 == 0) goto L87
            java.lang.Object r0 = r8.next()
            cb.n r0 = (cb.n) r0
            java.util.ArrayList r3 = r7.f9468q
            java.util.Iterator r3 = r3.iterator()
        L48:
            boolean r4 = r3.hasNext()
            if (r4 == 0) goto L6d
            java.lang.Object r4 = r3.next()
            r5 = r4
            cb.n r5 = (cb.n) r5
            com.honeyspace.sdk.source.entity.IconItem r5 = r5.d()
            int r5 = r5.getId()
            com.honeyspace.sdk.source.entity.IconItem r6 = r0.d()
            int r6 = r6.getId()
            if (r5 != r6) goto L69
            r5 = r1
            goto L6a
        L69:
            r5 = r2
        L6a:
            if (r5 == 0) goto L48
            goto L6e
        L6d:
            r4 = 0
        L6e:
            cb.n r4 = (cb.n) r4
            if (r4 == 0) goto L36
            com.honeyspace.ui.common.iconview.IconView r0 = r7.n(r4)
            if (r0 == 0) goto L36
            i1.a r3 = new i1.a
            r4 = 11
            r3.<init>(r4, r7, r0)
            android.animation.AnimatorSet r0 = r0.getRemoveAnimation(r3)
            r9.play(r0)
            goto L36
        L87:
            m6.s r8 = new m6.s
            r0 = 5
            r8.<init>(r0, r7)
            r9.addListener(r8)
            r8.j r8 = new r8.j
            r0 = 3
            r8.<init>(r0, r7, r10)
            r9.addListener(r8)
            r9.start()
            r7.f9471t = r9
            goto La2
        L9f:
            r10.mo181invoke()
        La2:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: eb.j.b(java.util.List, boolean, um.a):void");
    }
}
