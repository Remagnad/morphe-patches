package la;

import android.content.ClipData;
import android.content.ClipDescription;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.LayerDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.LoggingConstants;
import com.honeyspace.common.utils.IntentExtensionKt;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.common.taskbar.TaskbarConstants;
import com.honeyspace.ui.common.util.GroupTask;
import eb.r2;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16799e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f16800h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f16801i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f(int i6, Object obj, Object obj2) {
        super(2);
        this.f16799e = i6;
        this.f16800h = obj;
        this.f16801i = obj2;
    }

    /*  JADX ERROR: JadxRuntimeException in pass: LoopRegionVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r4v5 java.lang.Object, still in use, count: 2, list:
          (r4v5 java.lang.Object) from 0x00ba: PHI (r4 I:??) = (r4v1 java.lang.Object), (r4v5 java.lang.Object) binds: [B:33:0x00b9, B:57:0x00ba] A[DONT_GENERATE, DONT_INLINE]
          (r4v5 java.lang.Object) from 0x009f: CHECK_CAST (ha.e) (r4v5 java.lang.Object)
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
    public final void invoke(com.honeyspace.ui.common.drag.DropTarget r8, com.honeyspace.ui.common.drag.DragInfo r9) {
        /*
            Method dump skipped, instruction units count: 268
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: la.f.invoke(com.honeyspace.ui.common.drag.DropTarget, com.honeyspace.ui.common.drag.DragInfo):void");
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        Task task1;
        Task.TaskKey taskKey;
        n nVar = n.f17980a;
        int i6 = this.f16799e;
        int i10 = 0;
        Object obj3 = this.f16801i;
        Object obj4 = this.f16800h;
        switch (i6) {
            case 0:
                invoke((DropTarget) obj, (DragInfo) obj2);
                break;
            case 1:
                invoke((DropTarget) obj, (DragInfo) obj2);
                break;
            case 2:
                PairAppsItem pairAppsItem = (PairAppsItem) obj;
                Context context = (Context) obj2;
                gi.k.m(pairAppsItem, "pairAppsItem");
                gi.k.m(context, "context");
                ((r2) obj4).f9545e.v((View) obj3, pairAppsItem, context);
                break;
            case 3:
                View view = (View) obj;
                lb.a aVar = (lb.a) obj2;
                gi.k.m(view, "view");
                gi.k.m(aVar, ParserConstants.TAG_ITEM);
                nb.l lVar = (nb.l) obj4;
                LogTagBuildersKt.info(lVar, "onLongClicked " + aVar);
                BuildersKt__Builders_commonKt.launch$default(lVar.getHoneyPotScope(), null, null, new nb.g(lVar, null), 3, null);
                if (lVar.f18164m != null) {
                    IconItem iconItem = aVar.f16822e;
                    AppItem appItem = iconItem instanceof AppItem ? (AppItem) iconItem : null;
                    if (appItem != null) {
                        Intent intent = new Intent();
                        GroupTask groupTask = aVar.f16823h;
                        intent.putExtra("android.intent.extra.TASK_ID", (groupTask == null || (task1 = groupTask.getTask1()) == null || (taskKey = task1.key) == null) ? null : Integer.valueOf(taskKey.f4893id));
                        intent.putExtra("android.intent.extra.USER", appItem.getComponent().getUser());
                        IntentExtensionKt.putExtraForDnDSaLogging(intent, LoggingConstants.DND_REQUEST_FROM_TASK_BAR);
                        view.startDragAndDrop(new ClipData(new ClipDescription(appItem.getLabel().getValue(), new String[]{"application/vnd.android.task"}), new ClipData.Item(intent)), new ob.a(view, i10), null, 2816);
                    }
                }
                ((Context) obj3).getContentResolver().call(Uri.parse(TaskbarConstants.EDGE_PROVIDER_URI), TaskbarConstants.CLOSE_EDGE_PANEL, (String) null, new Bundle());
                break;
            case 4:
                invoke((DropTarget) obj, (DragInfo) obj2);
                break;
            case 5:
                invoke((DropTarget) obj, (DragInfo) obj2);
                break;
            case 6:
                Bitmap bitmap = (Bitmap) obj;
                Bitmap bitmap2 = (Bitmap) obj2;
                gi.k.m(bitmap, "light");
                gi.k.m(bitmap2, "dark");
                td.b bVar = (td.b) obj4;
                Context context2 = bVar.f23030a;
                bVar.f23031b.put((String) obj3, new LayerDrawable(new BitmapDrawable[]{new BitmapDrawable(context2.getResources(), bitmap), new BitmapDrawable(context2.getResources(), bitmap2)}));
                break;
            default:
                invoke((DropTarget) obj, (DragInfo) obj2);
                break;
        }
        return nVar;
    }
}
