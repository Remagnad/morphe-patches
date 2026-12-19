package jc;

import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15367e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15368h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ q(HotseatViewModel hotseatViewModel, int i6) {
        super(2);
        this.f15367e = i6;
        this.f15368h = hotseatViewModel;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x005e  */
    /*  JADX ERROR: JadxRuntimeException in pass: SwitchBreakVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r1v6 java.lang.Object, still in use, count: 2, list:
          (r1v6 java.lang.Object) from 0x005a: PHI (r1 I:??) = (r1v3 java.lang.Object), (r1v6 java.lang.Object) binds: [B:20:0x0059, B:32:0x005a] A[DONT_GENERATE, DONT_INLINE]
          (r1v6 java.lang.Object) from 0x0043: CHECK_CAST (fc.i) (r1v6 java.lang.Object)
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
            r4 = this;
            mm.n r0 = mm.n.f17980a
            int r1 = r4.f15367e
            switch(r1) {
                case 0: goto L7f;
                case 1: goto L73;
                case 2: goto L21;
                case 3: goto L15;
                case 4: goto L9;
                default: goto L7;
            }
        L7:
            goto L8b
        L9:
            java.lang.Number r5 = (java.lang.Number) r5
            int r5 = r5.intValue()
            com.honeyspace.sdk.source.entity.IconItem r6 = (com.honeyspace.sdk.source.entity.IconItem) r6
            r4.invoke(r5, r6)
            return r0
        L15:
            java.lang.Number r5 = (java.lang.Number) r5
            int r5 = r5.intValue()
            com.honeyspace.sdk.source.entity.IconItem r6 = (com.honeyspace.sdk.source.entity.IconItem) r6
            r4.invoke(r5, r6)
            return r0
        L21:
            com.honeyspace.sdk.source.entity.AppItem r5 = (com.honeyspace.sdk.source.entity.AppItem) r5
            java.lang.Boolean r6 = (java.lang.Boolean) r6
            boolean r6 = r6.booleanValue()
            java.lang.String r1 = "appItem"
            gi.k.m(r5, r1)
            com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel r4 = r4.f15368h
            if (r6 == 0) goto L6d
            java.util.ArrayList r6 = r4.P
            java.util.Iterator r6 = r6.iterator()
        L38:
            boolean r1 = r6.hasNext()
            if (r1 == 0) goto L59
            java.lang.Object r1 = r6.next()
            r2 = r1
            fc.i r2 = (fc.i) r2
            int r3 = r5.getId()
            com.honeyspace.sdk.source.entity.IconItem r2 = r2.b()
            int r2 = r2.getId()
            if (r3 != r2) goto L55
            r2 = 1
            goto L56
        L55:
            r2 = 0
        L56:
            if (r2 == 0) goto L38
            goto L5a
        L59:
            r1 = 0
        L5a:
            fc.i r1 = (fc.i) r1
            if (r1 == 0) goto L72
            java.util.ArrayList r5 = r4.P
            r5.remove(r1)
            gc.a r4 = r4.f6992k
            dc.m r4 = (dc.m) r4
            java.lang.String r5 = "remove promise item when package add"
            r4.a(r1, r5)
            goto L72
        L6d:
            com.honeyspace.sdk.database.HoneyDataSource r4 = r4.f6994l
            r5.updatePromiseItem(r4)
        L72:
            return r0
        L73:
            java.lang.Number r5 = (java.lang.Number) r5
            int r5 = r5.intValue()
            com.honeyspace.sdk.source.entity.IconItem r6 = (com.honeyspace.sdk.source.entity.IconItem) r6
            r4.invoke(r5, r6)
            return r0
        L7f:
            java.lang.Number r5 = (java.lang.Number) r5
            int r5 = r5.intValue()
            com.honeyspace.sdk.source.entity.IconItem r6 = (com.honeyspace.sdk.source.entity.IconItem) r6
            r4.invoke(r5, r6)
            return r0
        L8b:
            java.lang.Number r5 = (java.lang.Number) r5
            int r5 = r5.intValue()
            com.honeyspace.sdk.source.entity.IconItem r6 = (com.honeyspace.sdk.source.entity.IconItem) r6
            r4.invoke(r5, r6)
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: jc.q.invoke(java.lang.Object, java.lang.Object):java.lang.Object");
    }

    public final void invoke(int i6, IconItem iconItem) {
        int i10 = this.f15367e;
        HotseatViewModel hotseatViewModel = this.f15368h;
        switch (i10) {
            case 0:
                HotseatViewModel.Z(hotseatViewModel, i6, iconItem, false, 4);
                break;
            case 1:
                HotseatViewModel.Z(hotseatViewModel, i6, iconItem, false, 4);
                break;
            case 2:
            default:
                HotseatViewModel.Z(hotseatViewModel, i6, iconItem, false, 4);
                break;
            case 3:
                HotseatViewModel.Z(hotseatViewModel, i6, iconItem, false, 4);
                break;
            case 4:
                HotseatViewModel.Z(hotseatViewModel, i6, iconItem, false, 4);
                break;
        }
    }
}
