package com.honeyspace.ui.common.util;

import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import cn.m;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.ScreenView;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FocusHelper implements LogTag {
    private static final boolean DEBUG = false;
    public static final FocusHelper INSTANCE = new FocusHelper();
    private static final String tag = "FocusHelper";

    private FocusHelper() {
    }

    private final CellLayout getCellLayoutChildrenForIndex(ViewGroup viewGroup, int i6) {
        View childAt = viewGroup.getChildAt(i6);
        ViewGroup viewGroup2 = childAt instanceof ViewGroup ? (ViewGroup) childAt : null;
        if (viewGroup2 != null) {
            return (CellLayout) m.D0(m.z0(k9.a.B(viewGroup2), FocusHelper$getCellLayoutChildrenForIndex$lambda$4$$inlined$filterIsInstance$1.INSTANCE));
        }
        return null;
    }

    private final View getFirstFocusableIconInReadingOrder(CellLayout cellLayout, boolean z2) {
        int cellX = cellLayout.getCellX();
        int cellY = cellLayout.getCellY();
        for (int i6 = 0; i6 < cellY; i6++) {
            int i10 = z2 ? -1 : 1;
            int i11 = z2 ? cellX - 1 : 0;
            while (true) {
                if (i11 >= 0 && i11 < cellX) {
                    View childAt = cellLayout.getChildAt(i11, i6);
                    if (childAt != null && childAt.isFocusable()) {
                        return childAt;
                    }
                    i11 += i10;
                }
            }
        }
        return null;
    }

    private final View getFirstFocusableIconInReverseReadingOrder(CellLayout cellLayout, boolean z2) {
        int cellX = cellLayout.getCellX();
        int cellY = cellLayout.getCellY() - 1;
        while (true) {
            if (-1 >= cellY) {
                return null;
            }
            int i6 = z2 ? 1 : -1;
            int i10 = z2 ? 0 : cellX - 1;
            while (true) {
                if (i10 >= 0 && i10 < cellX) {
                    View childAt = cellLayout.getChildAt(i10, cellY);
                    if (childAt != null && childAt.isFocusable()) {
                        return childAt;
                    }
                    i10 += i6;
                }
            }
            cellY--;
        }
    }

    private final ScreenView getHomeView(View view) {
        for (ViewParent parent = view.getParent(); parent != null; parent = parent.getParent()) {
            if ((parent instanceof ScreenView) && (parent instanceof ViewGroup)) {
                ScreenView screenView = (ScreenView) parent;
                if (screenView.isHomeScreenView()) {
                    return screenView;
                }
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final ViewGroup getHotSeatPotView(ScreenView screenView) {
        Object next;
        if (!(screenView instanceof ViewGroup)) {
            return null;
        }
        cn.f fVar = new cn.f(m.z0(k9.a.B((ViewGroup) screenView), FocusHelper$getHotSeatPotView$$inlined$filterIsInstance$1.INSTANCE));
        do {
            if (!fVar.hasNext()) {
                next = null;
                break;
            }
            next = fVar.next();
        } while (!((ScreenView) next).isHotSeatPotView());
        if (next instanceof ViewGroup) {
            return (ViewGroup) next;
        }
        return null;
    }

    private final int[][] getMatrixForHandleIconKey(int i6, CellLayout cellLayout, CellLayout cellLayout2) {
        return (i6 != 20 || cellLayout2 == null) ? FocusLogic.INSTANCE.createSparseMatrix(cellLayout) : FocusLogic.INSTANCE.createSparseMatrixWithHotseat(cellLayout, cellLayout2);
    }

    public static /* synthetic */ int[][] getMatrixForHandleIconKey$default(FocusHelper focusHelper, int i6, CellLayout cellLayout, CellLayout cellLayout2, int i10, Object obj) {
        if ((i10 & 4) != 0) {
            cellLayout2 = null;
        }
        return focusHelper.getMatrixForHandleIconKey(i6, cellLayout, cellLayout2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private final ViewGroup getWorkspacePotView(ScreenView screenView) {
        Object next;
        if (!(screenView instanceof ViewGroup)) {
            return null;
        }
        cn.f fVar = new cn.f(m.z0(k9.a.B((ViewGroup) screenView), FocusHelper$getWorkspacePotView$$inlined$filterIsInstance$1.INSTANCE));
        do {
            if (!fVar.hasNext()) {
                next = null;
                break;
            }
            next = fVar.next();
        } while (!((ScreenView) next).isWorkspacePotView());
        if (next instanceof ViewGroup) {
            return (ViewGroup) next;
        }
        return null;
    }

    private final View handleDefault(CellLayout cellLayout, CellLayout cellLayout2, int i6, View view) {
        if (i6 >= 0 && i6 < cellLayout.getChildCount()) {
            return cellLayout.getChildAt(i6);
        }
        if (cellLayout2 == null || cellLayout.getChildCount() > i6) {
            return view;
        }
        return i6 < cellLayout2.getChildCount() + cellLayout.getChildCount() ? cellLayout2.getChildAt(i6 - cellLayout.getChildCount()) : view;
    }

    private final View handleNextOrPrevPageLeftColumn(View view, int i6, int i10, int i11, FastRecyclerView fastRecyclerView, CellLayout cellLayout, int i12, boolean z2, View view2) {
        int i13 = i10 + 1;
        if (i12 == -5) {
            i13 = i10 - 1;
        }
        int i14 = i13;
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        int cellY = ((CellLayout.LayoutParams) layoutParams).getCellY();
        CellLayout cellLayoutChildrenForIndex = getCellLayoutChildrenForIndex(fastRecyclerView, i14);
        if (cellLayoutChildrenForIndex == null) {
            return view2;
        }
        FocusLogic focusLogic = FocusLogic.INSTANCE;
        int[][] iArrCreateSparseMatrixWithPivotColumn = focusLogic.createSparseMatrixWithPivotColumn(cellLayoutChildrenForIndex, -1, cellY);
        if (iArrCreateSparseMatrixWithPivotColumn == null) {
            LogTagBuildersKt.errorInfo(this, "Matrix is null. Skip this event. newIconIndex : " + i12);
            return view2;
        }
        int iHandleKeyEvent = focusLogic.handleKeyEvent(i6, iArrCreateSparseMatrixWithPivotColumn, 100, i14, i11, z2);
        if (iHandleKeyEvent != -8) {
            return iHandleKeyEvent != -4 ? cellLayoutChildrenForIndex.getChildAt(iHandleKeyEvent) : handlePreviousPageLastItem(fastRecyclerView, cellLayout, i10, z2);
        }
        return handleNextPageFirstItem(fastRecyclerView, cellLayout, i10, z2);
    }

    private final View handleNextPageFirstItem(FastRecyclerView fastRecyclerView, CellLayout cellLayout, int i6, boolean z2) {
        CellLayout cellLayout2;
        int i10 = i6 + 1;
        if (i10 >= fastRecyclerView.getPageCount()) {
            return null;
        }
        View childAt = fastRecyclerView.getChildAt(i10);
        ViewGroup viewGroup = childAt instanceof ViewGroup ? (ViewGroup) childAt : null;
        if (viewGroup == null || (cellLayout2 = (CellLayout) m.C0(m.z0(k9.a.B(viewGroup), FocusHelper$handleNextPageFirstItem$$inlined$filterIsInstance$1.INSTANCE))) == null) {
            return null;
        }
        View firstFocusableIconInReadingOrder = getFirstFocusableIconInReadingOrder(cellLayout2, z2);
        if (firstFocusableIconInReadingOrder != null || cellLayout == null) {
            return firstFocusableIconInReadingOrder;
        }
        FocusHelper focusHelper = INSTANCE;
        View firstFocusableIconInReadingOrder2 = focusHelper.getFirstFocusableIconInReadingOrder(cellLayout, z2);
        focusHelper.snapToPageAndUpdateAlpha(fastRecyclerView, i10);
        return firstFocusableIconInReadingOrder2;
    }

    private final View handlePrevOrNextPageRightColumn(View view, int i6, int i10, int i11, FastRecyclerView fastRecyclerView, CellLayout cellLayout, int i12, boolean z2, View view2) {
        int i13 = i10 - 1;
        if (i12 == -10) {
            i13 = i10 + 1;
        }
        int i14 = i13;
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        int cellY = ((CellLayout.LayoutParams) layoutParams).getCellY();
        CellLayout cellLayoutChildrenForIndex = getCellLayoutChildrenForIndex(fastRecyclerView, i14);
        if (cellLayoutChildrenForIndex == null) {
            return view2;
        }
        FocusLogic focusLogic = FocusLogic.INSTANCE;
        int[][] iArrCreateSparseMatrixWithPivotColumn = focusLogic.createSparseMatrixWithPivotColumn(cellLayoutChildrenForIndex, cellLayoutChildrenForIndex.getCellX(), cellY);
        if (iArrCreateSparseMatrixWithPivotColumn == null) {
            LogTagBuildersKt.errorInfo(this, "Matrix is null. Skip this event. newIconIndex : " + i12);
            return view2;
        }
        int iHandleKeyEvent = focusLogic.handleKeyEvent(i6, iArrCreateSparseMatrixWithPivotColumn, 100, i14, i11, z2);
        if (iHandleKeyEvent != -8) {
            return iHandleKeyEvent != -4 ? cellLayoutChildrenForIndex.getChildAt(iHandleKeyEvent) : handlePreviousPageLastItem(fastRecyclerView, cellLayout, i10, z2);
        }
        return handleNextPageFirstItem(fastRecyclerView, cellLayout, i10, z2);
    }

    private final View handlePrevPageFirstItem(FastRecyclerView fastRecyclerView, int i6, CellLayout cellLayout, boolean z2) {
        CellLayout cellLayout2;
        int i10 = i6 - 1;
        View firstFocusableIconInReadingOrder = null;
        if (i10 < 0) {
            return null;
        }
        View childAt = fastRecyclerView.getChildAt(i10);
        ViewGroup viewGroup = childAt instanceof ViewGroup ? (ViewGroup) childAt : null;
        if (viewGroup != null && (cellLayout2 = (CellLayout) m.C0(m.z0(k9.a.B(viewGroup), FocusHelper$handlePrevPageFirstItem$$inlined$filterIsInstance$1.INSTANCE))) != null && (firstFocusableIconInReadingOrder = getFirstFocusableIconInReadingOrder(cellLayout2, z2)) == null) {
            if (cellLayout != null) {
                firstFocusableIconInReadingOrder = INSTANCE.getFirstFocusableIconInReadingOrder(cellLayout, z2);
            }
            snapToPageAndUpdateAlpha(fastRecyclerView, i10);
        }
        return firstFocusableIconInReadingOrder;
    }

    private final View handlePreviousPageLastItem(FastRecyclerView fastRecyclerView, CellLayout cellLayout, int i6, boolean z2) {
        CellLayout cellLayout2;
        int i10 = i6 - 1;
        if (i10 < 0) {
            return null;
        }
        View childAt = fastRecyclerView.getChildAt(i6);
        ViewGroup viewGroup = childAt instanceof ViewGroup ? (ViewGroup) childAt : null;
        if (viewGroup == null || (cellLayout2 = (CellLayout) m.C0(m.z0(k9.a.B(viewGroup), FocusHelper$handlePreviousPageLastItem$$inlined$filterIsInstance$1.INSTANCE))) == null) {
            return null;
        }
        View firstFocusableIconInReverseReadingOrder = getFirstFocusableIconInReverseReadingOrder(cellLayout2, z2);
        if (firstFocusableIconInReverseReadingOrder != null || cellLayout == null) {
            return firstFocusableIconInReverseReadingOrder;
        }
        FocusHelper focusHelper = INSTANCE;
        View firstFocusableIconInReverseReadingOrder2 = focusHelper.getFirstFocusableIconInReverseReadingOrder(cellLayout, z2);
        focusHelper.snapToPageAndUpdateAlpha(fastRecyclerView, i10);
        return firstFocusableIconInReverseReadingOrder2;
    }

    private final void requestFocusOfNewIcon(View view, int i6, View view2) {
        if (view2 != null) {
            view2.requestFocus();
            playSoundEffect(i6, view);
        }
    }

    private final void requestFocusWithNewIcon(View view, int i6, ViewGroup viewGroup, ViewGroup viewGroup2, int i10, View view2) {
        if (viewGroup2 == viewGroup && i10 >= viewGroup.getChildCount()) {
            i10 -= viewGroup.getChildCount();
        }
        if (viewGroup2 != null) {
            if (view2 == null && i10 >= 0) {
                view2 = viewGroup2.getChildAt(i10);
            }
            requestFocusOfNewIcon(view, i6, view2);
        }
    }

    private final void snapToPageAndUpdateAlpha(FastRecyclerView fastRecyclerView, int i6) {
        fastRecyclerView.snapToPage(i6);
    }

    public final ScreenView getScreenView(View view) {
        k.m(view, "view");
        for (ViewParent parent = view.getParent(); parent != null; parent = parent.getParent()) {
            if (parent instanceof ScreenView) {
                return (ScreenView) parent;
            }
        }
        return null;
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }

    /* JADX WARN: Code duplicated, block: B:44:0x00d6  */
    public final boolean handleHotseatButtonKeyEvent(View view, int i6, KeyEvent keyEvent) {
        CellLayout cellLayout;
        int childCount;
        int[][] iArrCreateSparseMatrix;
        View view2;
        CellLayout cellLayout2;
        CellLayout cellLayoutChildrenForIndex;
        View childAt;
        k.m(view, "v");
        k.m(keyEvent, "e");
        FocusLogic focusLogic = FocusLogic.INSTANCE;
        boolean zShouldConsume = focusLogic.shouldConsume(i6);
        if (keyEvent.getAction() != 1 && zShouldConsume) {
            ViewParent parent = view.getParent();
            k.k(parent, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout");
            CellLayout cellLayout3 = (CellLayout) parent;
            ViewGroup workspacePotView = getWorkspacePotView(getHomeView(view));
            View childAt2 = workspacePotView != null ? workspacePotView.getChildAt(0) : null;
            FastRecyclerView fastRecyclerView = childAt2 instanceof FastRecyclerView ? (FastRecyclerView) childAt2 : null;
            if (fastRecyclerView == null) {
                return true;
            }
            int nextPage = fastRecyclerView.getNextPage();
            int pageCount = fastRecyclerView.getPageCount();
            int iIndexOfChild = cellLayout3.indexOfChild(view);
            CellLayout cellLayoutChildrenForIndex2 = getCellLayoutChildrenForIndex(fastRecyclerView, nextPage);
            if (cellLayoutChildrenForIndex2 == null) {
                return true;
            }
            if (i6 == 19) {
                int[][] iArrCreateSparseMatrixWithHotseat = focusLogic.createSparseMatrixWithHotseat(cellLayoutChildrenForIndex2, cellLayout3);
                childCount = cellLayoutChildrenForIndex2.getChildCount() + iIndexOfChild;
                iArrCreateSparseMatrix = iArrCreateSparseMatrixWithHotseat;
                cellLayout = cellLayoutChildrenForIndex2;
            } else {
                cellLayout = cellLayout3;
                childCount = iIndexOfChild;
                iArrCreateSparseMatrix = focusLogic.createSparseMatrix(cellLayout3);
            }
            int iHandleKeyEvent = focusLogic.handleKeyEvent(i6, iArrCreateSparseMatrix, childCount, nextPage, pageCount, view.getResources().getConfiguration().getLayoutDirection() == 1);
            if (iHandleKeyEvent == -10 || iHandleKeyEvent == -9) {
                snapToPageAndUpdateAlpha(fastRecyclerView, nextPage + 1);
            } else {
                if (iHandleKeyEvent == -8) {
                    int i10 = nextPage + 1;
                    cellLayoutChildrenForIndex = getCellLayoutChildrenForIndex(fastRecyclerView, i10);
                    k.j(cellLayoutChildrenForIndex);
                    childAt = cellLayoutChildrenForIndex.getChildAt(0);
                    snapToPageAndUpdateAlpha(fastRecyclerView, i10);
                } else if (iHandleKeyEvent == -5) {
                    snapToPageAndUpdateAlpha(fastRecyclerView, nextPage - 1);
                } else if (iHandleKeyEvent == -4) {
                    int i11 = nextPage - 1;
                    cellLayoutChildrenForIndex = getCellLayoutChildrenForIndex(fastRecyclerView, i11);
                    k.j(cellLayoutChildrenForIndex);
                    childAt = cellLayoutChildrenForIndex.getChildAt(cellLayoutChildrenForIndex.getChildCount() - 1);
                    snapToPageAndUpdateAlpha(fastRecyclerView, i11);
                } else if (iHandleKeyEvent == -3) {
                    int i12 = nextPage - 1;
                    cellLayoutChildrenForIndex = getCellLayoutChildrenForIndex(fastRecyclerView, i12);
                    k.j(cellLayoutChildrenForIndex);
                    childAt = cellLayoutChildrenForIndex.getChildAt(0);
                    snapToPageAndUpdateAlpha(fastRecyclerView, i12);
                } else if (iHandleKeyEvent == -2) {
                    snapToPageAndUpdateAlpha(fastRecyclerView, nextPage - 1);
                }
                cellLayout2 = cellLayoutChildrenForIndex;
                view2 = childAt;
                requestFocusWithNewIcon(view, i6, cellLayoutChildrenForIndex2, cellLayout2, iHandleKeyEvent, view2);
            }
            view2 = null;
            cellLayout2 = cellLayout;
            requestFocusWithNewIcon(view, i6, cellLayoutChildrenForIndex2, cellLayout2, iHandleKeyEvent, view2);
        }
        return zShouldConsume;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x00fe A[PHI: r0
      0x00fe: PHI (r0v7 android.view.View) = (r0v5 android.view.View), (r0v5 android.view.View), (r0v8 android.view.View), (r0v8 android.view.View) binds: [B:29:0x00f0, B:30:0x00f2, B:25:0x00d9, B:26:0x00db] A[DONT_GENERATE, DONT_INLINE]] */
    public final boolean handleIconKeyEvent(View view, int i6, KeyEvent keyEvent) {
        View firstFocusableIconInReverseReadingOrder;
        k.m(view, "v");
        k.m(keyEvent, "e");
        FocusLogic focusLogic = FocusLogic.INSTANCE;
        boolean zShouldConsume = focusLogic.shouldConsume(i6);
        if (keyEvent.getAction() != 1 && zShouldConsume) {
            ViewParent parent = view.getParent();
            k.k(parent, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout");
            CellLayout cellLayout = (CellLayout) parent;
            FastRecyclerView frViewTypeParent = cellLayout.getFrViewTypeParent();
            k.k(frViewTypeParent, "null cannot be cast to non-null type com.honeyspace.ui.common.FastRecyclerView");
            int iIndexOfChild = cellLayout.indexOfChild(view);
            int pageIndex = cellLayout.getPageIndex();
            int childCount = frViewTypeParent.getChildCount();
            ViewGroup hotSeatPotView = getHotSeatPotView(getHomeView(view));
            View viewHandlePrevOrNextPageRightColumn = null;
            View childAt = hotSeatPotView != null ? hotSeatPotView.getChildAt(0) : null;
            CellLayout cellLayout2 = childAt instanceof CellLayout ? (CellLayout) childAt : null;
            int[][] matrixForHandleIconKey = getMatrixForHandleIconKey(i6, cellLayout, cellLayout2);
            boolean z2 = view.getResources().getConfiguration().getLayoutDirection() == 1;
            CellLayout cellLayout3 = cellLayout2;
            int iHandleKeyEvent = focusLogic.handleKeyEvent(i6, matrixForHandleIconKey, iIndexOfChild, pageIndex, childCount, z2);
            switch (iHandleKeyEvent) {
                case -10:
                    viewHandlePrevOrNextPageRightColumn = handlePrevOrNextPageRightColumn(view, i6, pageIndex, childCount, frViewTypeParent, cellLayout3, iHandleKeyEvent, z2, null);
                    break;
                case -9:
                    viewHandlePrevOrNextPageRightColumn = handleNextOrPrevPageLeftColumn(view, i6, pageIndex, childCount, frViewTypeParent, cellLayout3, iHandleKeyEvent, z2, null);
                    break;
                case -8:
                    viewHandlePrevOrNextPageRightColumn = handleNextPageFirstItem(frViewTypeParent, cellLayout3, pageIndex, z2);
                    break;
                case -7:
                    firstFocusableIconInReverseReadingOrder = getFirstFocusableIconInReverseReadingOrder(cellLayout, z2);
                    if (firstFocusableIconInReverseReadingOrder == null && cellLayout3 != null) {
                        viewHandlePrevOrNextPageRightColumn = INSTANCE.getFirstFocusableIconInReverseReadingOrder(cellLayout3, z2);
                        cellLayout3.requestFocus();
                    } else {
                        viewHandlePrevOrNextPageRightColumn = firstFocusableIconInReverseReadingOrder;
                    }
                    break;
                case -6:
                    firstFocusableIconInReverseReadingOrder = getFirstFocusableIconInReadingOrder(cellLayout, z2);
                    if (firstFocusableIconInReverseReadingOrder == null && cellLayout3 != null) {
                        viewHandlePrevOrNextPageRightColumn = INSTANCE.getFirstFocusableIconInReadingOrder(cellLayout3, z2);
                        cellLayout3.requestFocus();
                    } else {
                        viewHandlePrevOrNextPageRightColumn = firstFocusableIconInReverseReadingOrder;
                    }
                    break;
                case -5:
                    viewHandlePrevOrNextPageRightColumn = handleNextOrPrevPageLeftColumn(view, i6, pageIndex, childCount, frViewTypeParent, cellLayout3, iHandleKeyEvent, z2, null);
                    break;
                case -4:
                    viewHandlePrevOrNextPageRightColumn = handlePreviousPageLastItem(frViewTypeParent, cellLayout3, pageIndex, z2);
                    break;
                case -3:
                    viewHandlePrevOrNextPageRightColumn = handlePrevPageFirstItem(frViewTypeParent, pageIndex, cellLayout3, z2);
                    break;
                case -2:
                    viewHandlePrevOrNextPageRightColumn = handlePrevOrNextPageRightColumn(view, i6, pageIndex, childCount, frViewTypeParent, cellLayout3, iHandleKeyEvent, z2, null);
                    break;
                case -1:
                    break;
                default:
                    viewHandlePrevOrNextPageRightColumn = handleDefault(cellLayout, cellLayout3, iHandleKeyEvent, null);
                    break;
            }
            requestFocusOfNewIcon(view, i6, viewHandlePrevOrNextPageRightColumn);
        }
        return zShouldConsume;
    }

    public final void playSoundEffect(int i6, View view) {
        k.m(view, "v");
        if (i6 != 92) {
            if (i6 != 93) {
                if (i6 != 122) {
                    if (i6 != 123) {
                        switch (i6) {
                            case 21:
                                view.playSoundEffect(1);
                                break;
                            case 22:
                                view.playSoundEffect(3);
                                break;
                        }
                    }
                }
            }
            view.playSoundEffect(4);
            return;
        }
        view.playSoundEffect(2);
    }
}
