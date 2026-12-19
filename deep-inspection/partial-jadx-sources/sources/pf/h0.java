package pf;

import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20093e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20094h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ h0(WorkspaceViewModel workspaceViewModel, int i6) {
        super(2);
        this.f20093e = i6;
        this.f20094h = workspaceViewModel;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x005a  */
    /*  JADX ERROR: JadxRuntimeException in pass: SwitchBreakVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r1v6 java.lang.Object, still in use, count: 2, list:
          (r1v6 java.lang.Object) from 0x0056: PHI (r1 I:??) = (r1v3 java.lang.Object), (r1v6 java.lang.Object) binds: [B:20:0x0055, B:38:0x0056] A[DONT_GENERATE, DONT_INLINE]
          (r1v6 java.lang.Object) from 0x0043: CHECK_CAST (lf.i0) (r1v6 java.lang.Object)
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
    @Override // um.e
    public final java.lang.Object invoke(java.lang.Object r5, java.lang.Object r6) {
        /*
            Method dump skipped, instruction units count: 204
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: pf.h0.invoke(java.lang.Object, java.lang.Object):java.lang.Object");
    }

    public final void invoke(int i6, IconItem iconItem) {
        int i10 = this.f20093e;
        WorkspaceViewModel workspaceViewModel = this.f20094h;
        switch (i10) {
            case 0:
                WorkspaceViewModel.A0(workspaceViewModel, i6, iconItem, false, 4);
                break;
            case 1:
                WorkspaceViewModel.A0(workspaceViewModel, i6, iconItem, false, 4);
                break;
            case 2:
                WorkspaceViewModel.A0(workspaceViewModel, i6, iconItem, false, 4);
                break;
            case 3:
                WorkspaceViewModel.A0(workspaceViewModel, i6, iconItem, false, 4);
                break;
            case 4:
                WorkspaceViewModel.A0(workspaceViewModel, i6, iconItem, false, 4);
                break;
            case 5:
            default:
                WorkspaceViewModel.A0(workspaceViewModel, i6, iconItem, false, 4);
                break;
            case 6:
                WorkspaceViewModel.A0(workspaceViewModel, i6, iconItem, false, 4);
                break;
            case 7:
                WorkspaceViewModel.A0(workspaceViewModel, i6, iconItem, false, 4);
                break;
        }
    }
}
