package of;

import android.graphics.Point;
import android.graphics.Rect;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.source.entity.A11yMovableItem;
import com.honeyspace.sdk.source.entity.BaseItem;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.MoveItemFrom;
import com.honeyspace.ui.common.AnnounceResources;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator;
import com.honeyspace.ui.common.accessibility.CustomAction;
import com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class f0 extends AccessibilityMoveOperator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IconView f19031e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AccessibilityUtils f19032h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final WorkspaceCellLayout f19033i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final FastRecyclerView f19034j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final WorkspaceViewModel f19035k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final HoneySharedData f19036l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final AnnounceResources f19037m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f0(IconView iconView, AccessibilityUtils accessibilityUtils, WorkspaceCellLayout workspaceCellLayout, FastRecyclerView fastRecyclerView, WorkspaceViewModel workspaceViewModel, HoneySharedData honeySharedData) {
        super(iconView, accessibilityUtils, workspaceCellLayout);
        gi.k.m(iconView, "iconView");
        gi.k.m(accessibilityUtils, "accessibilityUtils");
        gi.k.m(workspaceCellLayout, "workspaceCellLayout");
        gi.k.m(workspaceViewModel, "workspaceViewModel");
        this.f19031e = iconView;
        this.f19032h = accessibilityUtils;
        this.f19033i = workspaceCellLayout;
        this.f19034j = fastRecyclerView;
        this.f19035k = workspaceViewModel;
        this.f19036l = honeySharedData;
        this.f19037m = new AnnounceResources(getContext());
    }

    public final Point a(int i6) {
        WorkspaceCellLayout workspaceCellLayout = this.f19033i;
        return new Point(i6 % workspaceCellLayout.getCellX(), i6 / workspaceCellLayout.getCellX());
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final void endMoveItem(CustomAction.EndReason endReason) {
        Object next;
        gi.k.m(endReason, "reason");
        int i6 = b0.f18947a[endReason.ordinal()];
        WorkspaceCellLayout workspaceCellLayout = this.f19033i;
        AccessibilityUtils accessibilityUtils = this.f19032h;
        if (i6 == 1) {
            sendMoveEvent(false);
        } else if (i6 == 2 && accessibilityUtils.getMoveFrom() == MoveItemFrom.WORKSPACE) {
            IconView iconView = this.f19031e;
            workspaceCellLayout.E(iconView);
            WorkspaceViewModel workspaceViewModel = this.f19035k;
            Iterator<T> it = workspaceViewModel.f0.iterator();
            do {
                if (!it.hasNext()) {
                    next = null;
                    break;
                }
                next = it.next();
            } while (!(((lf.i0) next).getItem().getId() == iconView.getItemId()));
            lf.i0 i0Var = (lf.i0) next;
            if (i0Var != null) {
                workspaceViewModel.f0.remove(i0Var);
            }
        }
        accessibilityUtils.setMoveMode(false, MoveItemFrom.WORKSPACE);
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = this.f19034j.getAdapter();
        if (adapter != null) {
            adapter.updateItemAccessibility(0);
        }
        CellLayout.setEditGuideVisible$default(workspaceCellLayout, 4, false, 2, null);
        super.endMoveItem(endReason);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final AccessibilityUtils getAccessibilityUtils() {
        return this.f19032h;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Rect getCellRect(int i6) {
        Point pointA = a(i6);
        WorkspaceCellLayout workspaceCellLayout = this.f19033i;
        int cellWidth = workspaceCellLayout.getCellWidth();
        int cellHeight = workspaceCellLayout.getCellHeight();
        FastRecyclerView fastRecyclerView = this.f19034j;
        int paddingLeft = (pointA.x * cellWidth) + fastRecyclerView.getPaddingLeft();
        int topMarginForSyncOnGuide = (pointA.y * cellHeight) + fastRecyclerView.getTopMarginForSyncOnGuide();
        return new Rect(paddingLeft, topMarginForSyncOnGuide, cellWidth + paddingLeft, cellHeight + topMarginForSyncOnGuide);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final int getCellSize() {
        WorkspaceCellLayout workspaceCellLayout = this.f19033i;
        return workspaceCellLayout.getCellY() * workspaceCellLayout.getCellX();
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final String getContentDescription(int i6) {
        Point pointA = a(i6);
        lf.i0 i0VarT = this.f19033i.t(pointA);
        BaseItem item = i0VarT != null ? i0VarT.getItem() : null;
        AnnounceResources announceResources = this.f19037m;
        if (item == null || item.getId() == this.f19031e.getItemId() || !(item instanceof A11yMovableItem)) {
            return announceResources.getMoveToEmptyCell(pointA);
        }
        String a11yLabel = ((A11yMovableItem) item).getA11yLabel();
        return item instanceof FolderItem ? announceResources.getAddToFolder(a11yLabel) : announceResources.getCreateFolder(a11yLabel);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final IconView getIconView() {
        return this.f19031e;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final CoroutineScope getScope() {
        return ViewExtensionKt.getViewScope(this.f19034j);
    }

    /* JADX WARN: Code duplicated, block: B:35:0x00a8  */
    /* JADX WARN: Code duplicated, block: B:37:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:43:0x00d1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:44:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:45:0x00eb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:46:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Object moveItem(int i6, Continuation continuation) {
        c0 c0Var;
        lf.i0 i0VarH0;
        Point pointA;
        WorkspaceCellLayout workspaceCellLayout;
        lf.i0 i0VarT;
        CustomAction.MoveType moveType;
        int i10;
        WorkspaceViewModel workspaceViewModel;
        AnnounceResources announceResources;
        if (continuation instanceof c0) {
            c0Var = (c0) continuation;
            int i11 = c0Var.f18988k;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                c0Var.f18988k = i11 - Integer.MIN_VALUE;
            } else {
                c0Var = new c0(this, continuation);
            }
        } else {
            c0Var = new c0(this, continuation);
        }
        Object objB = c0Var.f18986i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = c0Var.f18988k;
        if (i12 == 0) {
            uh.a.l0(objB);
            IconView iconView = this.f19031e;
            int itemId = iconView.getItemId();
            WorkspaceViewModel workspaceViewModel2 = this.f19035k;
            i0VarH0 = workspaceViewModel2.h0(itemId);
            if (i0VarH0 == null && this.f19032h.getMoveFrom() == MoveItemFrom.HOTSEAT) {
                int itemId2 = iconView.getItemId();
                c0Var.f18984e = this;
                c0Var.f18985h = i6;
                c0Var.f18988k = 1;
                objB = workspaceViewModel2.B(itemId2, c0Var);
                if (objB == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            pointA = this.a(i6);
            workspaceCellLayout = this.f19033i;
            i0VarT = workspaceCellLayout.t(pointA);
            if (i0VarH0 != null || i0VarT == null || i0VarH0.getItem().getId() == i0VarT.getItem().getId()) {
                moveType = CustomAction.MoveType.MOVE_TO_POINT;
            } else {
                moveType = i0VarT.getItem() instanceof FolderItem ? CustomAction.MoveType.MOVE_TO_FOLDER : CustomAction.MoveType.MAKE_FOLDER;
            }
            i10 = b0.f18948b[moveType.ordinal()];
            workspaceViewModel = this.f19035k;
            announceResources = this.f19037m;
            if (i10 != 1) {
                if (i10 != 2) {
                    if (i10 == 3 && i0VarH0 != null && i0VarT != null) {
                        workspaceViewModel.C(uh.a.P(i0VarH0.getItem(), i0VarT.getItem()));
                        workspaceCellLayout.announceForAccessibility(announceResources.getFolderCreated());
                    }
                } else if (i0VarT != null) {
                    IconView iconView2 = this.f19031e;
                    workspaceViewModel.s(iconView2.getItemId(), i0VarT.getId());
                    workspaceCellLayout.E(iconView2);
                    workspaceCellLayout.announceForAccessibility(announceResources.getMovedIntoFolder());
                }
            } else if (i0VarH0 != null) {
                workspaceViewModel.D(i0VarH0.getItem(), workspaceViewModel.Y(workspaceCellLayout.getPageIndex()), pointA.x, pointA.y, true, false);
                workspaceCellLayout.announceForAccessibility(announceResources.getItemMoved());
            }
            return mm.n.f17980a;
        }
        if (i12 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        int i13 = c0Var.f18985h;
        f0 f0Var = c0Var.f18984e;
        uh.a.l0(objB);
        i6 = i13;
        this = f0Var;
        i0VarH0 = (lf.i0) objB;
        pointA = this.a(i6);
        workspaceCellLayout = this.f19033i;
        i0VarT = workspaceCellLayout.t(pointA);
        moveType = i0VarH0 != null ? CustomAction.MoveType.MOVE_TO_POINT : CustomAction.MoveType.MOVE_TO_POINT;
        i10 = b0.f18948b[moveType.ordinal()];
        workspaceViewModel = this.f19035k;
        announceResources = this.f19037m;
        if (i10 != 1) {
            if (i10 != 2) {
                if (i10 == 3) {
                    workspaceViewModel.C(uh.a.P(i0VarH0.getItem(), i0VarT.getItem()));
                    workspaceCellLayout.announceForAccessibility(announceResources.getFolderCreated());
                }
            } else if (i0VarT != null) {
                IconView iconView3 = this.f19031e;
                workspaceViewModel.s(iconView3.getItemId(), i0VarT.getId());
                workspaceCellLayout.E(iconView3);
                workspaceCellLayout.announceForAccessibility(announceResources.getMovedIntoFolder());
            }
        } else if (i0VarH0 != null) {
            workspaceViewModel.D(i0VarH0.getItem(), workspaceViewModel.Y(workspaceCellLayout.getPageIndex()), pointA.x, pointA.y, true, false);
            workspaceCellLayout.announceForAccessibility(announceResources.getItemMoved());
        }
        return mm.n.f17980a;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final void sendMoveEvent(boolean z2) {
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this.f19035k), null, null, new d0(this, z2, null), 3, null);
    }

    /* JADX WARN: Code duplicated, block: B:24:0x006a  */
    /* JADX WARN: Code duplicated, block: B:34:0x008b  */
    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Object shouldMakeVirtualView(int i6, Continuation continuation) {
        e0 e0Var;
        lf.i0 i0VarH0;
        lf.i0 i0VarT;
        if (continuation instanceof e0) {
            e0Var = (e0) continuation;
            int i10 = e0Var.f19021k;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                e0Var.f19021k = i10 - Integer.MIN_VALUE;
            } else {
                e0Var = new e0(this, continuation);
            }
        } else {
            e0Var = new e0(this, continuation);
        }
        Object objB = e0Var.f19019i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = e0Var.f19021k;
        boolean z2 = true;
        if (i11 == 0) {
            uh.a.l0(objB);
            IconView iconView = this.f19031e;
            int itemId = iconView.getItemId();
            WorkspaceViewModel workspaceViewModel = this.f19035k;
            i0VarH0 = workspaceViewModel.h0(itemId);
            if (i0VarH0 == null && this.f19032h.getMoveFrom() == MoveItemFrom.HOTSEAT) {
                int itemId2 = iconView.getItemId();
                e0Var.f19017e = this;
                e0Var.f19018h = i6;
                e0Var.f19021k = 1;
                objB = workspaceViewModel.B(itemId2, e0Var);
                if (objB == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            if (i0VarH0 != null) {
                return Boxing.boxBoolean(false);
            }
            i0VarT = this.f19033i.t(this.a(i6));
            if (i0VarT != null && (i0VarH0.isFolderItem() || !(i0VarT.getItem() instanceof A11yMovableItem))) {
                z2 = false;
            }
            return Boxing.boxBoolean(z2);
        }
        if (i11 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        int i12 = e0Var.f19018h;
        f0 f0Var = e0Var.f19017e;
        uh.a.l0(objB);
        i6 = i12;
        this = f0Var;
        i0VarH0 = (lf.i0) objB;
        if (i0VarH0 != null) {
            return Boxing.boxBoolean(false);
        }
        i0VarT = this.f19033i.t(this.a(i6));
        if (i0VarT != null) {
            z2 = false;
        }
        return Boxing.boxBoolean(z2);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final void startMoveItem() {
        MoveItemFrom moveItemFrom = MoveItemFrom.WORKSPACE;
        AccessibilityUtils accessibilityUtils = this.f19032h;
        accessibilityUtils.setMoveMode(true, moveItemFrom);
        if (accessibilityUtils.getMoveFrom() == moveItemFrom) {
            sendMoveEvent(true);
        }
        FastRecyclerView fastRecyclerView = this.f19034j;
        setHost(fastRecyclerView);
        setHoneyExploreByTouchHelper(new HoneyExploreByTouchHelper(this));
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = fastRecyclerView.getAdapter();
        if (adapter != null) {
            adapter.updateItemAccessibility(4);
        }
        CellLayout.setEditGuideVisible$default(this.f19033i, 0, false, 2, null);
        super.startMoveItem();
    }
}
