package pf;

import android.graphics.Point;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.PendingItem;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.OtherType;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class y0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ DragInfo f20330e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DragItem f20331h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f20332i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f20333j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Point f20334k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Point f20335l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ Point f20336m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.v f20337n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final /* synthetic */ int f20338o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.v f20339p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y0(DragInfo dragInfo, DragItem dragItem, WorkspaceViewModel workspaceViewModel, int i6, Point point, Point point2, Point point3, kotlin.jvm.internal.v vVar, int i10, kotlin.jvm.internal.v vVar2) {
        super(0);
        this.f20330e = dragInfo;
        this.f20331h = dragItem;
        this.f20332i = workspaceViewModel;
        this.f20333j = i6;
        this.f20334k = point;
        this.f20335l = point2;
        this.f20336m = point3;
        this.f20337n = vVar;
        this.f20338o = i10;
        this.f20339p = vVar2;
    }

    /* JADX WARN: Code duplicated, block: B:31:0x00bb  */
    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        HomeScreen.OpenFolder openFolder = HomeScreen.OpenFolder.INSTANCE;
        DragInfo dragInfo = this.f20330e;
        boolean z2 = false;
        boolean z3 = dragInfo.from(openFolder) || dragInfo.from(HoneyType.HOTSEAT) || dragInfo.from(HomeScreen.StackedWidgetEdit.INSTANCE);
        HoneyType honeyType = HoneyType.HOTSEAT;
        DragItem dragItem = this.f20331h;
        Boolean boolFrom = dragItem.from(honeyType);
        if (boolFrom != null && boolFrom.booleanValue()) {
            z3 = true;
        }
        int[] iArr = new int[2];
        WorkspaceViewModel workspaceViewModel = this.f20332i;
        int i6 = this.f20333j;
        Point point = this.f20334k;
        int i10 = point.x;
        int i11 = point.y;
        Point point2 = this.f20335l;
        boolean zQ = workspaceViewModel.Q(iArr, i6, i10, i11, point2.x, point2.y, this.f20336m, true);
        kotlin.jvm.internal.v vVar = this.f20337n;
        WorkspaceViewModel workspaceViewModel2 = this.f20332i;
        if (zQ) {
            vVar.f16615e = true;
            if (dragItem.getItem() instanceof PendingItem) {
                BaseItem item = dragItem.getItem();
                gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PendingItem");
                PendingItem pendingItem = (PendingItem) item;
                int i12 = this.f20333j;
                int i13 = iArr[0];
                int i14 = iArr[1];
                workspaceViewModel2.getClass();
                if (pendingItem.isShortcut()) {
                    pendingItem.setCellX(i13);
                    pendingItem.setCellY(i14);
                    pendingItem.setPageId(i12);
                    workspaceViewModel2.P0(pendingItem);
                } else {
                    int iY = workspaceViewModel2.y(pendingItem.getComponentName(), pendingItem.getUser());
                    pendingItem.setWidgetId(iY);
                    if (pendingItem.getWidgetFromAddItemActivity()) {
                        WorkspaceViewModel.E(workspaceViewModel2, pendingItem, i12, i13, i14, false, 48);
                    } else {
                        um.e eVar = workspaceViewModel2.f7614r1;
                        if (eVar == null) {
                            gi.k.Z("widgetConfigurationRunnable");
                            throw null;
                        }
                        if (((Boolean) eVar.invoke(Integer.valueOf(iY), Boolean.FALSE)).booleanValue()) {
                            pendingItem.setCellX(i13);
                            pendingItem.setCellY(i14);
                            pendingItem.setPageId(i12);
                            workspaceViewModel2.f7605o1 = pendingItem;
                        } else {
                            WorkspaceViewModel.E(workspaceViewModel2, pendingItem, i12, i13, i14, false, 48);
                        }
                    }
                }
            } else {
                WorkspaceViewModel.E(this.f20332i, dragItem.getItem(), this.f20333j, iArr[0], iArr[1], z3, 32);
            }
        } else {
            BaseItem item2 = dragItem.getItem();
            boolean z9 = vVar.f16615e;
            workspaceViewModel2.getClass();
            if (((item2 instanceof PendingItem) || dragInfo.from(openFolder) || dragInfo.from(honeyType) || dragInfo.from(AppScreen.OpenFolder.INSTANCE) || dragInfo.from(AppScreen.Normal.INSTANCE) || dragInfo.from(OtherType.QUICK_OPTION)) && !z9) {
                z2 = true;
            }
            if (!z2 && vVar.f16615e) {
                WorkspaceViewModel.w(this.f20332i, uh.a.O(dragItem.getItem()), this.f20338o, z3, false, null, null, 120);
                this.f20339p.f16615e = true;
            } else {
                WorkspaceViewModel.l(workspaceViewModel2);
            }
        }
        return mm.n.f17980a;
    }
}
