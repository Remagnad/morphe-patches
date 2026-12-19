package com.honeyspace.ui.honeypots.folder.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.View;
import androidx.recyclerview.widget.t2;
import bb.i;
import bb.j;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.source.entity.MultiSelectMode;
import com.honeyspace.ui.common.AnnounceResources;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.OtherType;
import eb.e2;
import eb.z1;
import f9.y1;
import gi.k;
import hb.i0;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class OpenFolderFRView extends FastRecyclerView implements View.OnDragListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6799e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f6800h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f6801i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f6802j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Job f6803k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Job f6804l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public i0 f6805m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public a f6806n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OpenFolderFRView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6799e = "OpenFolderFRView";
        this.f6800h = getTag();
        this.f6801i = -1;
        this.f6802j = -1;
        this.f6806n = y1.f10799u;
        setClipChildren(true);
        setClipToPadding(true);
        setOnDragListener(this);
    }

    private final boolean getCanDragToLeftPage() {
        int nextPage = getNextPage();
        if (isRtl()) {
            if (nextPage >= getChildCount() - 1) {
                return false;
            }
        } else if (nextPage <= 0) {
            return false;
        }
        return true;
    }

    private final boolean getCanDragToRightPage() {
        int nextPage = getNextPage();
        if (isRtl()) {
            if (nextPage <= 0) {
                return false;
            }
        } else if (nextPage >= getChildCount() - 1) {
            return false;
        }
        return true;
    }

    private final Job getScrollJob() {
        return BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new eb.y1(this, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Job getScrollPauseJob() {
        return BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new z1(this, null), 3, null);
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void announcePageInfo(boolean z2, boolean z3) {
        Context context = getContext();
        k.l(context, "context");
        announceForAccessibility(new AnnounceResources(context).getPageInfo(getFrViewModel().getCurrentPage().getValue().intValue() + 1, getFrViewModel().getPageCount().getValue().intValue(), -1, -1));
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final t2 createViewHolder(int i6, boolean z2) {
        LogTagBuildersKt.info(this, "createViewHolder " + i6);
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
        t2 t2VarCreateViewHolder = adapter != null ? adapter.createViewHolder(this, 0) : null;
        k.k(t2VarCreateViewHolder, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRViewAdapter.CellLayoutHolder");
        e2 e2Var = (e2) t2VarCreateViewHolder;
        Integer numValueOf = Integer.valueOf(i6);
        i iVar = e2Var.f9355e;
        ((j) iVar).f3695j = numValueOf;
        addView(iVar.getRoot());
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter2 = getAdapter();
        if (adapter2 != null) {
            adapter2.addPage(e2Var, i6);
        }
        iVar.f3692e.setCancelCloseFolderOperation(this.f6806n);
        return e2Var;
    }

    public final void d() {
        LogTagBuildersKt.info(this, "clearScrollHint()");
        if (getScrollX() != getScrollForPage(getNextPage())) {
            snapToPage(getNextPage());
        } else {
            if (getScroller().isFinished()) {
                return;
            }
            getScroller().abortAnimation();
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public final e2 getViewHolder(int i6) {
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = getAdapter();
        if ((adapter != null ? adapter.getViewHolder(i6) : null) == null) {
            return null;
        }
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter2 = getAdapter();
        t2 viewHolder = adapter2 != null ? adapter2.getViewHolder(i6) : null;
        k.k(viewHolder, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRViewAdapter.CellLayoutHolder");
        return (e2) viewHolder;
    }

    public final void f(int i6) {
        LogTagBuildersKt.info(this, "checkScrollHint() direction: " + i6);
        if (this.f6801i != i6) {
            LogTagBuildersKt.info(this, "showScrollHint() direction: " + i6);
            int scrollForPage = (getScrollForPage(getNextPage()) + ((int) ((i6 == 0 ? -0.07f : 0.07f) * getWidth()))) - getScrollX();
            if (scrollForPage != 0) {
                getScroller().startScroll(getScrollX(), scrollForPage, 500);
                invalidate();
            }
            this.f6801i = i6;
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public boolean getAllowOverScroll() {
        return getPageCount() > 1;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final int getChildGap(int i6, int i10) {
        return getPaddingRight() + getPaddingLeft();
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final CellLayout getCurrentCellLayout(int i6) {
        i iVar;
        e2 viewHolder = getViewHolder(i6);
        if (viewHolder == null || (iVar = viewHolder.f9355e) == null) {
            return null;
        }
        return iVar.f3692e;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public String getFrViewTag() {
        return this.f6800h;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public boolean getSupportCoverSyncPage() {
        return false;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView, android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6799e;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void insertNavigatePageEventLog(boolean z2) {
        String str;
        i0 i0Var = this.f6805m;
        if (i0Var == null) {
            k.Z("folderViewModel");
            throw null;
        }
        if (k.d(i0Var.O, HomeScreen.Normal.INSTANCE)) {
            i0 i0Var2 = this.f6805m;
            if (i0Var2 == null) {
                k.Z("folderViewModel");
                throw null;
            }
            MultiSelectMode multiSelectMode = (MultiSelectMode) i0Var2.f13065e0.getValue();
            str = multiSelectMode != null && multiSelectMode.getVisibility() ? SALogging.Constants.Screen.HOME_FOLDER_SELECT_MODE : SALogging.Constants.Screen.HOME_FOLDER_PAGE;
        } else {
            i0 i0Var3 = this.f6805m;
            if (i0Var3 == null) {
                k.Z("folderViewModel");
                throw null;
            }
            MultiSelectMode multiSelectMode2 = (MultiSelectMode) i0Var3.f13065e0.getValue();
            str = multiSelectMode2 != null && multiSelectMode2.getVisibility() ? SALogging.Constants.Screen.APPS_FOLDER_SELECT_MODE : SALogging.Constants.Screen.APPS_FOLDER_PRIMARY;
        }
        String str2 = str;
        SALogging saLogging = getSaLogging();
        Context context = getContext();
        k.l(context, "context");
        SALogging.insertEventLog$default(saLogging, context, str2, SALogging.Constants.Event.NAVIGATE_PAGE, z2 ? 1L : 0L, null, null, 48, null);
    }

    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        i iVar;
        OpenFolderCellLayout openFolderCellLayout;
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        if (numValueOf != null && numValueOf.intValue() == 3) {
            i0 i0Var = this.f6805m;
            if (i0Var == null) {
                k.Z("folderViewModel");
                throw null;
            }
            DragInfo dragInfo = i0Var.X;
            if (dragInfo != null && dragInfo.from(OtherType.ADD_ITEM)) {
                i0 i0Var2 = this.f6805m;
                if (i0Var2 == null) {
                    k.Z("folderViewModel");
                    throw null;
                }
                i0Var2.q1(dragEvent);
            }
            i0 i0Var3 = this.f6805m;
            if (i0Var3 == null) {
                k.Z("folderViewModel");
                throw null;
            }
            DragInfo dragInfo2 = i0Var3.X;
            if (dragInfo2 != null) {
                LogTagBuildersKt.info(this, "ACTION_DROP " + dragInfo2);
                FastRecyclerViewModel frViewModel = getFrViewModel();
                int[] iArr = new int[2];
                getLocationOnScreen(iArr);
                float x2 = dragEvent.getX() + iArr[0];
                float y2 = dragEvent.getY() + iArr[1];
                e2 viewHolder = getViewHolder(frViewModel.getCurrentPage().getValue().intValue());
                if (viewHolder != null && (iVar = viewHolder.f9355e) != null && (openFolderCellLayout = iVar.f3692e) != null) {
                    int i6 = OpenFolderCellLayout.f6785p;
                    openFolderCellLayout.e(dragInfo2, x2, y2, true);
                }
            }
        } else if (numValueOf != null && numValueOf.intValue() == 4) {
            if (isScrolledInDragState()) {
                i0 i0Var4 = this.f6805m;
                if (i0Var4 == null) {
                    k.Z("folderViewModel");
                    throw null;
                }
                boolean zD = k.d(i0Var4.O, HomeScreen.Normal.INSTANCE);
                SALogging saLogging = getSaLogging();
                Context context = getContext();
                k.l(context, "context");
                SALogging.insertEventLog$default(saLogging, context, zD ? SALogging.Constants.Screen.HOME_FOLDER_PAGE : SALogging.Constants.Screen.APPS_FOLDER_PRIMARY, SALogging.Constants.Event.APP_TWO_HAND_DRAG_AND_DROP, 0L, zD ? "3" : "4", null, 40, null);
            }
            setScrolledInDragState(false);
        }
        return true;
    }

    public final void setCancelCloseFolderOperation(a aVar) {
        k.m(aVar, "operation");
        this.f6806n = aVar;
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void showScrollHintOnDragOver(float f10, CellLayout cellLayout) {
        k.m(cellLayout, "cellLayout");
        Job job = this.f6804l;
        if ((job != null && job.isActive()) || getChildCount() < 2) {
            return;
        }
        int paddingRight = (getPaddingRight() + getPaddingLeft() + cellLayout.getWidth()) * (isRtl() ? (getChildCount() - indexOfChild(cellLayout)) - 1 : indexOfChild(cellLayout));
        int left = cellLayout.getLeft() - paddingRight;
        int right = cellLayout.getRight() - paddingRight;
        float cellWidth = cellLayout.getCellWidth() * 0.3f;
        boolean z2 = f10 < ((float) left) + cellWidth;
        boolean z3 = f10 > ((float) right) - cellWidth;
        if (getCanDragToLeftPage() && z2) {
            f(0);
            if (this.f6802j != 0) {
                Job job2 = this.f6803k;
                if (job2 != null) {
                    Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
                }
                this.f6803k = null;
            }
            if (this.f6803k == null) {
                this.f6802j = 0;
                this.f6803k = getScrollJob();
                return;
            }
            return;
        }
        if (!getCanDragToRightPage() || !z3) {
            Job job3 = this.f6803k;
            if (job3 != null) {
                Job.DefaultImpls.cancel$default(job3, (CancellationException) null, 1, (Object) null);
            }
            this.f6803k = null;
            if (this.f6801i != -1) {
                d();
                this.f6801i = -1;
                return;
            }
            return;
        }
        f(1);
        if (this.f6802j != 1) {
            Job job4 = this.f6803k;
            if (job4 != null) {
                Job.DefaultImpls.cancel$default(job4, (CancellationException) null, 1, (Object) null);
            }
            this.f6803k = null;
        }
        if (this.f6803k == null) {
            this.f6802j = 1;
            this.f6803k = getScrollJob();
        }
    }

    @Override // com.honeyspace.ui.common.FastRecyclerView
    public final void updateScrollingInDragState() {
        i0 i0Var = this.f6805m;
        if (i0Var == null) {
            k.Z("folderViewModel");
            throw null;
        }
        if (i0Var.N0()) {
            setScrolledInDragState(true);
        }
    }
}
