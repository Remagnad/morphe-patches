package of;

import android.animation.AnimatorSet;
import android.view.View;
import androidx.databinding.ObservableList;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.source.entity.SpannableItem;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.GridOccupancy;
import com.honeyspace.ui.common.animation.ItemRemoveAnimationCreator;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class z1 extends o1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f19400a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ n2 f19401b;

    public /* synthetic */ z1(n2 n2Var, int i6) {
        this.f19400a = i6;
        this.f19401b = n2Var;
    }

    public final void a(lf.i0 i0Var, boolean z2) {
        mm.n nVar;
        WorkspaceCellLayout workspaceCellLayout;
        GridOccupancy occupied;
        int iC = i0Var.c();
        n2 n2Var = this.f19401b;
        kf.k kVarQ = n2Var.q(iC);
        if (kVarQ == null || (workspaceCellLayout = kVarQ.f16511h) == null || (occupied = workspaceCellLayout.getOccupied()) == null) {
            nVar = null;
        } else {
            occupied.markCells(i0Var.d(), i0Var.e(), i0Var.getSpanX(), i0Var.getSpanY(), z2);
            nVar = mm.n.f17980a;
        }
        if (nVar == null) {
            LogTagBuildersKt.info(n2Var, "markCells failed by invalid pageId =" + i0Var.c() + ", " + i0Var.getItem());
        }
    }

    /* JADX WARN: Code duplicated, block: B:22:0x003f  */
    /* JADX WARN: Multi-variable type inference failed */
    /*  JADX ERROR: JadxRuntimeException in pass: SwitchBreakVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r4v6 java.lang.Object, still in use, count: 2, list:
          (r4v6 java.lang.Object) from 0x003b: PHI (r4 I:??) = (r4v3 java.lang.Object), (r4v6 java.lang.Object) binds: [B:19:0x003a, B:24:0x003b] A[DONT_GENERATE, DONT_INLINE]
          (r4v6 java.lang.Object) from 0x0028: CHECK_CAST (lf.i0) (r4v6 java.lang.Object)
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
    @Override // androidx.databinding.ObservableList.OnListChangedCallback
    public final void onItemRangeChanged(androidx.databinding.ObservableList r3, int r4, int r5) {
        /*
            r2 = this;
            int r5 = r2.f19400a
            switch(r5) {
                case 0: goto L6;
                default: goto L5;
            }
        L5:
            return
        L6:
            if (r3 == 0) goto L41
            java.lang.Object r3 = r3.get(r4)
            lf.i0 r3 = (lf.i0) r3
            if (r3 == 0) goto L41
            boolean r4 = r3.f16967l
            if (r4 == 0) goto L41
            of.n2 r2 = r2.f19401b
            java.util.ArrayList r2 = r2.A
            java.util.Iterator r2 = r2.iterator()
        L1c:
            boolean r4 = r2.hasNext()
            r5 = 1
            if (r4 == 0) goto L3a
            java.lang.Object r4 = r2.next()
            r0 = r4
            lf.i0 r0 = (lf.i0) r0
            int r0 = r0.getId()
            int r1 = r3.getId()
            if (r0 != r1) goto L36
            r0 = r5
            goto L37
        L36:
            r0 = 0
        L37:
            if (r0 == 0) goto L1c
            goto L3b
        L3a:
            r4 = 0
        L3b:
            lf.i0 r4 = (lf.i0) r4
            if (r4 == 0) goto L41
            r4.f16967l = r5
        L41:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: of.z1.onItemRangeChanged(androidx.databinding.ObservableList, int, int):void");
    }

    /* JADX WARN: Code duplicated, block: B:226:0x059a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:228:0x0566 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:236:0x006a A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:237:0x0074 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:238:0x01a3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:239:0x0104 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:241:0x00ed A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:247:0x0036 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:253:0x0036 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:25:0x008b  */
    /* JADX WARN: Code duplicated, block: B:262:0x025b A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:265:0x0227 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:53:0x010d  */
    /* JADX WARN: Code duplicated, block: B:54:0x011a  */
    /* JADX WARN: Code duplicated, block: B:57:0x0125  */
    /* JADX WARN: Code duplicated, block: B:59:0x012e  */
    /* JADX WARN: Code duplicated, block: B:60:0x0133  */
    /* JADX WARN: Multi-variable type inference failed */
    /*  JADX ERROR: JadxRuntimeException in pass: LoopRegionVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r3v17 java.lang.Object, still in use, count: 2, list:
          (r3v17 java.lang.Object) from 0x0257: PHI (r3 I:??) = (r3v14 java.lang.Object), (r3v17 java.lang.Object) binds: [B:94:0x0256, B:268:0x0257] A[DONT_GENERATE, DONT_INLINE]
          (r3v17 java.lang.Object) from 0x0244: CHECK_CAST (lf.i0) (r3v17 java.lang.Object)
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
    @Override // androidx.databinding.ObservableList.OnListChangedCallback
    public final void onItemRangeInserted(androidx.databinding.ObservableList r25, int r26, int r27) {
        /*
            Method dump skipped, instruction units count: 1490
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: of.z1.onItemRangeInserted(androidx.databinding.ObservableList, int, int):void");
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // androidx.databinding.ObservableList.OnListChangedCallback
    public final void onItemRangeRemoved(ObservableList observableList, int i6, int i10) {
        int i11 = this.f19400a;
        n2 n2Var = this.f19401b;
        switch (i11) {
            case 0:
                HashMap map = new HashMap();
                if (observableList != null) {
                    Iterator<T> it = observableList.iterator();
                    while (it.hasNext()) {
                        map.put(Integer.valueOf(((lf.i0) it.next()).getId()), Boolean.TRUE);
                    }
                }
                ArrayList arrayList = n2Var.A;
                ArrayList arrayList2 = new ArrayList();
                Iterator it2 = arrayList.iterator();
                while (true) {
                    Object[] objArr = 0;
                    if (!it2.hasNext()) {
                        for (lf.i0 i0Var : nm.m.C0(arrayList2)) {
                            LogTagBuildersKt.info(n2Var, "onItemRangeRemoved id = " + i0Var.getId() + ", screen = " + i0Var.c());
                            kf.k kVarQ = n2Var.q(i0Var.c());
                            WorkspaceCellLayout workspaceCellLayout = kVarQ != null ? kVarQ.f16511h : null;
                            if (workspaceCellLayout != null) {
                                if (i0Var instanceof SpannableItem) {
                                    int iD = i0Var.d();
                                    int iE = i0Var.e();
                                    int spanX = i0Var.getSpanX();
                                    int spanY = i0Var.getSpanY();
                                    View childAt = workspaceCellLayout.getChildAt(iD, iE);
                                    if (childAt != null) {
                                        childAt.startAnimation(ItemRemoveAnimationCreator.INSTANCE.createItemRemoveAnimation(childAt));
                                    }
                                    workspaceCellLayout.removeItem(iD, iE, spanX, spanY);
                                } else if (i0Var.f16967l && (workspaceCellLayout.getChildAt(i0Var.d(), i0Var.e()) instanceof IconView)) {
                                    AnimatorSet animatorSet = new AnimatorSet();
                                    animatorSet.addListener(new y1(n2Var, 1));
                                    animatorSet.addListener(new y1(n2Var, objArr == true ? 1 : 0));
                                    View childAt2 = workspaceCellLayout.getChildAt(i0Var.d(), i0Var.e());
                                    gi.k.k(childAt2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
                                    animatorSet.play(((IconView) childAt2).getRemoveAnimation(new p8.t(workspaceCellLayout, i0Var, 13, n2Var)));
                                    animatorSet.start();
                                } else {
                                    CellLayout.removeItem$default(workspaceCellLayout, i0Var.d(), i0Var.e(), 0, 0, 12, null);
                                }
                                n2Var.A.remove(i0Var);
                                Honey honeyG = n2Var.g(i0Var.getItem().getId());
                                if (honeyG != null) {
                                    HoneyPot.removeHoney$default(n2Var.f19196p, honeyG, false, 2, null);
                                }
                            }
                        }
                        break;
                    } else {
                        Object next = it2.next();
                        Boolean bool = (Boolean) map.get(Integer.valueOf(((lf.i0) next).getId()));
                        if (!(bool != null ? bool.booleanValue() : false)) {
                            arrayList2.add(next);
                        }
                    }
                }
                break;
            case 2:
                LogTagBuildersKt.info(n2Var, "reorderCallback, onItemRangeRemoved " + i10);
                break;
        }
    }
}
