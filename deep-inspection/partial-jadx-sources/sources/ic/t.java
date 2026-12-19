package ic;

import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Context;
import android.content.Intent;
import android.graphics.PointF;
import android.os.Process;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.PopupFolderMode;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DragShadowBuilderWrapper;
import com.honeyspace.ui.common.drag.DragType;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends o {
    public final HotseatCellLayout A;
    public final ClipDataHelper B;
    public final HoneyPot C;
    public final SALogging D;
    public final HoneySharedData E;
    public final String F;
    public DragAnimationOperator G;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(HotseatCellLayout hotseatCellLayout, ClipDataHelper clipDataHelper, HoneyPot honeyPot, SALogging sALogging, Context context, HoneySharedData honeySharedData) {
        super(context, hotseatCellLayout, clipDataHelper);
        gi.k.m(honeyPot, "parentHoney");
        gi.k.m(sALogging, "saLogging");
        gi.k.m(context, "context");
        gi.k.m(honeySharedData, "honeySharedData");
        this.A = hotseatCellLayout;
        this.B = clipDataHelper;
        this.C = honeyPot;
        this.D = sALogging;
        this.E = honeySharedData;
        this.F = "HotseatOnHomeDragOperator";
    }

    /* JADX WARN: Code duplicated, block: B:64:0x016f  */
    /*  JADX ERROR: JadxRuntimeException in pass: IfRegionVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r3v28 java.lang.Object, still in use, count: 2, list:
          (r3v28 java.lang.Object) from 0x016b: PHI (r3 I:??) = (r3v25 java.lang.Object), (r3v28 java.lang.Object) binds: [B:61:0x016a, B:174:0x016b] A[DONT_GENERATE, DONT_INLINE]
          (r3v28 java.lang.Object) from 0x015f: CHECK_CAST (com.honeyspace.ui.common.drag.DragItem) (r3v28 java.lang.Object)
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
        	at jadx.core.dex.visitors.regions.IfRegionVisitor.visit(IfRegionVisitor.java:30)
        */
    @Override // ic.a
    public final boolean a(android.view.DragEvent r23) {
        /*
            Method dump skipped, instruction units count: 894
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ic.t.a(android.view.DragEvent):boolean");
    }

    @Override // ic.a
    public final boolean b(View view, int i6, PointF pointF) {
        gi.k.m(view, "view");
        Object tag = view.getTag();
        fc.i iVar = tag instanceof fc.i ? (fc.i) tag : null;
        IconItem iconItemB = iVar != null ? iVar.b() : null;
        if (iconItemB == null) {
            return false;
        }
        if (this.G == null) {
            this.G = DragAnimationOperator.Companion.getDragAnimationOperator(view);
        }
        Object tag2 = view.getTag();
        gi.k.k(tag2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.domain.model.HotseatItem");
        ClipDescription clipDescription = new ClipDescription(((fc.i) tag2).b().getLabel().toString(), new String[]{""});
        Intent intent = new Intent();
        intent.putExtra("android.intent.extra.USER", Process.myUserHandle());
        ClipData clipData = new ClipData(clipDescription, new ClipData.Item(intent));
        HotseatCellLayout hotseatCellLayout = this.A;
        ArrayList<DragItem> arrayListL = hotseatCellLayout.l(i6, view, iconItemB);
        HotseatViewModel hotseatViewModel = hotseatCellLayout.f6964n;
        if (hotseatViewModel == null) {
            gi.k.Z("viewModel");
            throw null;
        }
        ArrayList arrayList = new ArrayList();
        for (DragItem dragItem : arrayListL) {
            if (hotseatViewModel.f6994l.getHoneyData(dragItem.getItem().getId()) != null) {
                arrayList.add(dragItem);
            }
        }
        if (arrayListL.size() != arrayList.size()) {
            LogTagBuildersKt.info(this, "Cancel drag because there is invalid drag item");
            return false;
        }
        i iVarL = o.l(view, arrayListL);
        DragShadowBuilderWrapper dragShadowBuilderWrapper = DragShadowBuilderWrapper.INSTANCE;
        View.DragShadowBuilder dragShadowBuilderCreateDragShadowBuilder = dragShadowBuilderWrapper.createDragShadowBuilder(view, iVarL, arrayListL, false);
        View.DragShadowBuilder dragShadowBuilderCreateDragShadowBuilder$default = DragShadowBuilderWrapper.createDragShadowBuilder$default(dragShadowBuilderWrapper, view, iVarL, arrayListL, false, 8, null);
        this.f14269n = i6;
        DragAnimationOperator dragAnimationOperator = this.G;
        if (dragAnimationOperator != null) {
            if (view.startDragAndDrop(clipData, dragShadowBuilderCreateDragShadowBuilder, new DragInfo(arrayListL, new DragType(HomeScreen.Normal.INSTANCE, HoneyType.HOTSEAT, null, 0, null, 28, null), new p(2, this), new la.f(5, dragAnimationOperator, this)), 768)) {
                DragAnimationOperator.DefaultImpls.startDrag$default(dragAnimationOperator, arrayListL, 0.0f, new r9.p(view, dragShadowBuilderCreateDragShadowBuilder$default, arrayListL, this), 2, null);
                return true;
            }
            this.C.invokeSkipScroll();
            return false;
        }
        boolean zStartDragAndDrop = view.startDragAndDrop(clipData, dragShadowBuilderCreateDragShadowBuilder$default, new DragInfo(arrayListL, new DragType(HomeScreen.Normal.INSTANCE, HoneyType.HOTSEAT, null, 0, null, 28, null), new p(1, this), new m(1, this)), 768);
        if (zStartDragAndDrop) {
            List listQ0 = nm.m.Q0(arrayListL);
            ArrayList arrayList2 = new ArrayList();
            Iterator it = listQ0.iterator();
            while (it.hasNext()) {
                View view2 = ((DragItem) it.next()).getView();
                if (view2 != null) {
                    arrayList2.add(view2);
                }
            }
            Iterator it2 = arrayList2.iterator();
            while (it2.hasNext()) {
                ViewExtensionKt.removeFromParent((View) it2.next());
            }
            hotseatCellLayout.t(o.i(arrayListL), true);
            this.f14269n = i6;
            this.f14266k = false;
        } else {
            LogTagBuildersKt.info(this, "startDragAndDrop cancelled");
        }
        return zStartDragAndDrop;
    }

    @Override // ic.o
    public final void f() {
        HotseatCellLayout hotseatCellLayout = this.A;
        HotseatViewModel hotseatViewModel = hotseatCellLayout.f6964n;
        if (hotseatViewModel == null) {
            gi.k.Z("viewModel");
            throw null;
        }
        if (hotseatViewModel.f6999n0 instanceof PopupFolderMode) {
            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(hotseatCellLayout), null, null, new r(this, null), 3, null);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.F;
    }
}
