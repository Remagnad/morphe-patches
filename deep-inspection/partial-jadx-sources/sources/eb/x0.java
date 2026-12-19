package eb;

import android.graphics.Point;
import android.graphics.Rect;
import android.view.ViewParent;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.sdk.source.entity.MoveItemFrom;
import com.honeyspace.ui.common.AnnounceResources;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator;
import com.honeyspace.ui.common.accessibility.CustomAction;
import com.honeyspace.ui.common.accessibility.HoneyExploreByTouchHelper;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderCellLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 extends AccessibilityMoveOperator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IconView f9625e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AccessibilityUtils f9626h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final OpenFolderCellLayout f9627i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final FastRecyclerView f9628j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final bb.i f9629k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final AnnounceResources f9630l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(IconView iconView, AccessibilityUtils accessibilityUtils, OpenFolderCellLayout openFolderCellLayout, FastRecyclerView fastRecyclerView, bb.i iVar) {
        super(iconView, accessibilityUtils, openFolderCellLayout);
        gi.k.m(iconView, "iconView");
        gi.k.m(accessibilityUtils, "accessibilityUtils");
        gi.k.m(openFolderCellLayout, "openFolderCellLayout");
        this.f9625e = iconView;
        this.f9626h = accessibilityUtils;
        this.f9627i = openFolderCellLayout;
        this.f9628j = fastRecyclerView;
        this.f9629k = iVar;
        this.f9630l = new AnnounceResources(getContext());
    }

    public final Point a(int i6) {
        OpenFolderCellLayout openFolderCellLayout = this.f9627i;
        return new Point(i6 % openFolderCellLayout.getCellX(), i6 / openFolderCellLayout.getCellX());
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final void endMoveItem(CustomAction.EndReason endReason) {
        gi.k.m(endReason, "reason");
        this.f9626h.setMoveMode(false, MoveItemFrom.FOLDER);
        FastRecyclerView fastRecyclerView = this.f9628j;
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = fastRecyclerView.getAdapter();
        if (adapter != null) {
            adapter.updateItemAccessibility(0);
        }
        ViewParent parent = fastRecyclerView.getParent();
        gi.k.k(parent, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.presentation.OpenFolderContainerView");
        ((u1) parent).j(0);
        CellLayout.setEditGuideVisible$default(this.f9627i, 4, false, 2, null);
        super.endMoveItem(endReason);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final AccessibilityUtils getAccessibilityUtils() {
        return this.f9626h;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Rect getCellRect(int i6) {
        Point pointA = a(i6);
        OpenFolderCellLayout openFolderCellLayout = this.f9627i;
        int cellWidth = openFolderCellLayout.getCellWidth();
        int cellHeight = openFolderCellLayout.getCellHeight();
        int paddingLeft = openFolderCellLayout.getPaddingLeft();
        FastRecyclerView fastRecyclerView = this.f9628j;
        int paddingLeft2 = (pointA.x * cellWidth) + fastRecyclerView.getPaddingLeft() + paddingLeft + ((int) fastRecyclerView.getX());
        int paddingTop = (pointA.y * cellHeight) + fastRecyclerView.getPaddingTop() + openFolderCellLayout.getPaddingTop() + ((int) fastRecyclerView.getY());
        return new Rect(paddingLeft2, paddingTop, cellWidth + paddingLeft2, cellHeight + paddingTop);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final int getCellSize() {
        OpenFolderCellLayout openFolderCellLayout = this.f9627i;
        return openFolderCellLayout.getCellY() * openFolderCellLayout.getCellX();
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final String getContentDescription(int i6) {
        return this.f9630l.getMoveToEmptyCell(a(i6));
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final IconView getIconView() {
        return this.f9625e;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final CoroutineScope getScope() {
        hb.i0 i0Var;
        bb.i iVar = this.f9629k;
        if (iVar == null || (i0Var = iVar.f3693h) == null) {
            return null;
        }
        return ViewModelKt.getViewModelScope(i0Var);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Point getTouchOffset() {
        FastRecyclerView fastRecyclerView = this.f9628j;
        return new Point((int) fastRecyclerView.getX(), (int) fastRecyclerView.getY());
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Object moveItem(int i6, Continuation continuation) {
        Integer num;
        Point pointA = a(i6);
        bb.i iVar = this.f9629k;
        if (iVar != null && (num = iVar.f3695j) != null) {
            int cellSize = getCellSize() * num.intValue();
            int i10 = pointA.x;
            int i11 = pointA.y;
            OpenFolderCellLayout openFolderCellLayout = this.f9627i;
            int cellX = (openFolderCellLayout.getCellX() * i11) + i10 + cellSize;
            hb.i0 i0Var = iVar.f3693h;
            if (i0Var != null) {
                i0Var.V0(this.f9625e, cellX);
            }
            openFolderCellLayout.announceForAccessibility(this.f9630l.getItemMoved());
        }
        return mm.n.f17980a;
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final Object shouldMakeVirtualView(int i6, Continuation continuation) {
        return Boxing.boxBoolean(true);
    }

    @Override // com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator
    public final void startMoveItem() {
        this.f9626h.setMoveMode(true, MoveItemFrom.FOLDER);
        FastRecyclerView fastRecyclerView = this.f9628j;
        setHost(fastRecyclerView);
        setHoneyExploreByTouchHelper(new HoneyExploreByTouchHelper(this));
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter = fastRecyclerView.getAdapter();
        if (adapter != null) {
            adapter.updateItemAccessibility(4);
        }
        ViewParent parent = fastRecyclerView.getParent();
        gi.k.k(parent, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.presentation.OpenFolderContainerView");
        ((u1) parent).j(4);
        CellLayout.setEditGuideVisible$default(this.f9627i, 0, false, 2, null);
        super.startMoveItem();
    }
}
