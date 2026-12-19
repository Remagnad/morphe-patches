package com.honeyspace.ui.common;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.IntProperty;
import android.util.Property;
import android.view.DragEvent;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.ImageView;
import androidx.dynamicanimation.animation.p;
import androidx.dynamicanimation.animation.q;
import androidx.dynamicanimation.animation.r;
import cn.m;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.sdk.transition.SearchableView;
import com.honeyspace.ui.common.accessibility.AccessibilityMoveOperator;
import com.honeyspace.ui.common.drag.DragOutlinePresenter;
import com.honeyspace.ui.common.drag.DragOutlineProvider;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.util.LauncherAnimUtils;
import com.honeyspace.ui.common.widget.ResizeResult;
import com.honeyspace.ui.common.widget.WidgetDropAcceptable;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.Iterator;
import kotlin.jvm.internal.k;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public class CellLayout extends ViewGroup implements LogTag {
    private static final long BACKGROUND_ALPHA_DURATION_MS = 300;
    public static final Companion Companion = new Companion(null);
    private static final float EDIT_GUIDE_INVISIBLE_ALPHA = 0.0f;
    private static final float EDIT_GUIDE_VISIBLE_ALPHA = 0.5f;
    private static final long EDIT_GUIDE_VI_DURATION_MS = 300;
    public static final long REORDER_ANIMATION_DURATION_MS = 230;
    public static final float SCALE_DAMPING_VALUE = 0.78f;
    public static final float SCALE_STIFFNESS_VALUE = 200.0f;
    private AccessibilityMoveOperator accessibilityMoveOperator;
    private final mm.d accessibilityUtils$delegate;
    private final IntProperty<Drawable> alphaAnimator;
    private int cellHeight;
    private float cellLayoutBackgroundAlpha;
    private int cellLayoutHeight;
    private int cellLayoutWidth;
    private int cellWidth;
    private int cellX;
    private int cellY;
    private DragOutlineProvider dragOutlineProvider;
    private float editGuideAlpha;
    private Drawable editGuideDrawable;
    private boolean isBounceNeeded;
    private final boolean isRtl;
    private GridOccupancy occupied;
    private um.c onDropViewToCellFinished;
    private final int pageIndex;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(kotlin.jvm.internal.f fVar) {
            this();
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.CellLayout$getChildAt$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02401 extends k implements um.c {
        public static final C02401 INSTANCE = new C02401();

        public C02401() {
            super(1);
        }

        @Override // um.c
        public final Boolean invoke(View view) {
            gi.k.m(view, "it");
            return Boolean.valueOf(view.getLayoutParams() instanceof LayoutParams);
        }
    }

    /* JADX INFO: renamed from: com.honeyspace.ui.common.CellLayout$getFolderChildAt$1, reason: invalid class name and case insensitive filesystem */
    public static final class C02411 extends k implements um.c {
        public static final C02411 INSTANCE = new C02411();

        public C02411() {
            super(1);
        }

        @Override // um.c
        public final Boolean invoke(FolderIconView folderIconView) {
            gi.k.m(folderIconView, "it");
            return Boolean.valueOf(folderIconView.getLayoutParams() instanceof LayoutParams);
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    public CellLayout(Context context) {
        this(context, null, 2, 0 == true ? 1 : 0);
        gi.k.m(context, "context");
    }

    public static /* synthetic */ void addItem$default(CellLayout cellLayout, View view, int i6, int i10, int i11, int i12, int i13, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: addItem");
        }
        cellLayout.addItem(view, i6, i10, (i13 & 8) != 0 ? 1 : i11, (i13 & 16) != 0 ? 1 : i12);
    }

    public static /* synthetic */ void addViewToCellWithAnimation$default(CellLayout cellLayout, View view, float f10, float f11, int i6, int i10, int i11, int i12, boolean z2, int i13, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: addViewToCellWithAnimation");
        }
        cellLayout.addViewToCellWithAnimation(view, f10, f11, i6, i10, (i13 & 32) != 0 ? 1 : i11, (i13 & 64) != 0 ? 1 : i12, (i13 & 128) != 0 ? false : z2);
    }

    public static /* synthetic */ void calculateCellSize$default(CellLayout cellLayout, int i6, int i10, int i11, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: calculateCellSize");
        }
        if ((i11 & 1) != 0) {
            i6 = cellLayout.getWidth();
        }
        if ((i11 & 2) != 0) {
            i10 = cellLayout.getHeight();
        }
        cellLayout.calculateCellSize(i6, i10);
    }

    private final boolean canDragToLeftPage(int i6, int i10, FastRecyclerView fastRecyclerView) {
        if (this.isRtl) {
            if (i6 >= i10 - 1) {
                return false;
            }
        } else if (i6 <= 0 || fastRecyclerView.isVisibleScreen(i6 - 1)) {
            return false;
        }
        return true;
    }

    private final boolean canDragToRightPage(int i6, int i10, FastRecyclerView fastRecyclerView) {
        if (this.isRtl) {
            if (i6 <= 0) {
                return false;
            }
        } else if (i6 >= i10 - 1 || fastRecyclerView.isVisibleScreen(i6 + 1)) {
            return false;
        }
        return true;
    }

    public static /* synthetic */ LayoutParams createLayoutParams$default(CellLayout cellLayout, View view, int i6, int i10, int i11, int i12, int i13, Object obj) {
        if (obj == null) {
            return cellLayout.createLayoutParams(view, i6, i10, (i13 & 8) != 0 ? 1 : i11, (i13 & 16) != 0 ? 1 : i12);
        }
        throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: createLayoutParams");
    }

    private final void drawEditGuideView(Canvas canvas) {
        Drawable drawable = this.editGuideDrawable;
        if (drawable != null) {
            int intrinsicWidth = drawable.getIntrinsicWidth();
            int intrinsicHeight = drawable.getIntrinsicHeight();
            int i6 = this.cellX;
            for (int i10 = 1; i10 < i6; i10++) {
                int i11 = this.cellY;
                for (int i12 = 1; i12 < i11; i12++) {
                    int i13 = this.cellWidth * i10;
                    int i14 = this.cellHeight * i12;
                    drawable.setBounds(i13, i14, i13 + intrinsicWidth, i14 + intrinsicHeight);
                    if (canvas != null) {
                        drawable.draw(canvas);
                    }
                }
            }
        }
    }

    public static /* synthetic */ void dropViewToCell$default(CellLayout cellLayout, View view, float f10, float f11, int i6, int i10, int i11, int i12, Point point, int i13, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: dropViewToCell");
        }
        cellLayout.dropViewToCell(view, f10, f11, i6, i10, (i13 & 32) != 0 ? 1 : i11, (i13 & 64) != 0 ? 1 : i12, (i13 & 128) != 0 ? null : point);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void dropViewToCell$lambda$12$lambda$10(View view, float f10, float f11, androidx.dynamicanimation.animation.k kVar, float f12, float f13) {
        gi.k.m(view, "$view");
        view.setTranslationX(f10 * f12);
        view.setTranslationY(f11 * f12);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void dropViewToCell$lambda$12$lambda$11(CellLayout cellLayout, View view, androidx.dynamicanimation.animation.k kVar, boolean z2, float f10, float f11) {
        gi.k.m(cellLayout, "this$0");
        gi.k.m(view, "$view");
        um.c cVar = cellLayout.onDropViewToCellFinished;
        if (cVar != null) {
            cVar.invoke(view);
        }
    }

    private final Point getIconCenterPoint(IconView iconView, int i6, int i10) {
        IconView.Companion companion = IconView.Companion;
        Context context = iconView.getContext();
        gi.k.l(context, "context");
        return companion.getIconCenterPosition(context, i6, i10, iconView.getIconStyle());
    }

    public static /* synthetic */ boolean isOccupied$default(CellLayout cellLayout, int i6, int i10, int i11, int i12, int i13, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: isOccupied");
        }
        if ((i13 & 4) != 0) {
            i11 = 1;
        }
        if ((i13 & 8) != 0) {
            i12 = 1;
        }
        return cellLayout.isOccupied(i6, i10, i11, i12);
    }

    private final void measureChild(View view) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        LayoutParams layoutParams2 = (LayoutParams) layoutParams;
        layoutParams2.setup(this.cellWidth, this.cellHeight, this.cellX, this.isRtl);
        view.measure(View.MeasureSpec.makeMeasureSpec(((ViewGroup.MarginLayoutParams) layoutParams2).width, 1073741824), View.MeasureSpec.makeMeasureSpec(((ViewGroup.MarginLayoutParams) layoutParams2).height, 1073741824));
    }

    public static /* synthetic */ n pullNextPage$default(CellLayout cellLayout, DragEvent dragEvent, Point point, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: pullNextPage");
        }
        if ((i6 & 2) != 0) {
            point = new Point((int) dragEvent.getX(), (int) dragEvent.getY());
        }
        return cellLayout.pullNextPage(dragEvent, point);
    }

    public static /* synthetic */ void removeItem$default(CellLayout cellLayout, int i6, int i10, int i11, int i12, int i13, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: removeItem");
        }
        if ((i13 & 4) != 0) {
            i11 = 1;
        }
        if ((i13 & 8) != 0) {
            i12 = 1;
        }
        cellLayout.removeItem(i6, i10, i11, i12);
    }

    public static /* synthetic */ n setBackgroundAlpha$default(CellLayout cellLayout, float f10, boolean z2, int i6, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setBackgroundAlpha");
        }
        if ((i6 & 2) != 0) {
            z2 = true;
        }
        return cellLayout.setBackgroundAlpha(f10, z2);
    }

    public static /* synthetic */ n setEditGuideVisible$default(CellLayout cellLayout, int i6, boolean z2, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: setEditGuideVisible");
        }
        if ((i10 & 2) != 0) {
            z2 = true;
        }
        return cellLayout.setEditGuideVisible(i6, z2);
    }

    public final void addItem(View view, int i6) {
        gi.k.m(view, "view");
        int i10 = this.cellX;
        addItem(view, i6 % i10, i6 / i10, 1, 1);
    }

    public final void addViewToCellWithAnimation(View view, float f10, float f11, int i6) {
        gi.k.m(view, "view");
        int i10 = this.cellX;
        addViewToCellWithAnimation$default(this, view, f10, f11, i6 % i10, i6 / i10, 0, 0, false, 224, null);
    }

    public void calculateCellSize(int i6, int i10) {
        this.cellLayoutWidth = i6;
        this.cellLayoutHeight = i10;
        this.cellWidth = i6 / this.cellX;
        this.cellHeight = i10 / this.cellY;
    }

    public final ImageView createDropView(Drawable drawable, DragEvent dragEvent, int i6, int[] iArr) {
        gi.k.m(dragEvent, "event");
        gi.k.m(iArr, "locationOnScreen");
        ImageView imageView = new ImageView(getContext());
        imageView.setImageBitmap(drawable != null ? k9.a.v0(drawable, 0, 0, 7) : null);
        imageView.setColorFilter(drawable != null ? drawable.getColorFilter() : null);
        float f10 = i6 / 2;
        imageView.setX((dragEvent.getX() + iArr[0]) - f10);
        imageView.setY((dragEvent.getY() + iArr[1]) - f10);
        return imageView;
    }

    public LayoutParams createLayoutParams(View view, int i6, int i10, int i11, int i12) {
        gi.k.m(view, "view");
        LayoutParams layoutParams = new LayoutParams(i6, i10, i11, i12, null, null, false, 112, null);
        layoutParams.setup(this.cellWidth, this.cellHeight, this.cellX, this.isRtl);
        return layoutParams;
    }

    public final void dropViewToCell(View view, float f10, float f11, int i6) {
        gi.k.m(view, "view");
        int i10 = this.cellX;
        dropViewToCell$default(this, view, f10, f11, i6 % i10, i6 / i10, 0, 0, null, 224, null);
    }

    public final Point findCellCoordinate(int i6, int i10) {
        if (this.cellWidth <= 0 || this.cellHeight <= 0) {
            return new Point(0, 0);
        }
        if (this.isRtl) {
            i6 = getWidth() - i6;
        }
        return new Point(i6 / this.cellWidth, i10 / this.cellHeight);
    }

    public final View findChildByCoordinate(int i6, int i10) {
        Point pointFindCellCoordinate = findCellCoordinate(i6, i10);
        return getChildAt(pointFindCellCoordinate.x, pointFindCellCoordinate.y);
    }

    public final AccessibilityMoveOperator getAccessibilityMoveOperator() {
        return this.accessibilityMoveOperator;
    }

    public final AccessibilityUtils getAccessibilityUtils() {
        return (AccessibilityUtils) this.accessibilityUtils$delegate.getValue();
    }

    public final int getCellHeight() {
        return this.cellHeight;
    }

    public final int getCellLayoutHeight() {
        return this.cellLayoutHeight;
    }

    public final int getCellLayoutWidth() {
        return this.cellLayoutWidth;
    }

    public final Point getCellSize() {
        return new Point(this.cellX, this.cellY);
    }

    public final int getCellWidth() {
        return this.cellWidth;
    }

    public final int getCellX() {
        return this.cellX;
    }

    public final int getCellY() {
        return this.cellY;
    }

    /* JADX WARN: Code duplicated, block: B:14:0x004d  */
    public final View getChildAt(int i6, int i10) {
        Object next;
        boolean z2;
        cn.f fVar = new cn.f(m.z0(k9.a.B(this), C02401.INSTANCE));
        while (fVar.hasNext()) {
            next = fVar.next();
            ViewGroup.LayoutParams layoutParams = ((View) next).getLayoutParams();
            gi.k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
            LayoutParams layoutParams2 = (LayoutParams) layoutParams;
            if (i6 >= layoutParams2.getCellX()) {
                z2 = true;
                if (i6 > (layoutParams2.getCellHSpan() + layoutParams2.getCellX()) - 1 || i10 < layoutParams2.getCellY()) {
                    z2 = false;
                } else {
                    if (i10 > (layoutParams2.getCellVSpan() + layoutParams2.getCellY()) - 1) {
                        z2 = false;
                    }
                }
            } else {
                z2 = false;
            }
            if (z2) {
                return (View) next;
            }
        }
        next = null;
        return (View) next;
    }

    public final View getChildWithId(int i6) {
        Object next;
        Iterator it = k9.a.B(this).iterator();
        while (it.hasNext()) {
            next = it.next();
            KeyEvent.Callback callback = (View) next;
            if (((callback instanceof SearchableView) && ((SearchableView) callback).getItemId() == i6) || ((callback instanceof WidgetDropAcceptable) && ((WidgetDropAcceptable) callback).getContainerId() == i6)) {
                return (View) next;
            }
        }
        next = null;
        return (View) next;
    }

    public final View getChildWithRank(int i6) {
        int i10 = this.cellX;
        return getChildAt(i6 % i10, i6 / i10);
    }

    public final DragOutlineProvider getDragOutlineProvider() {
        return this.dragOutlineProvider;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0044  */
    public final FolderIconView getFolderChildAt(int i6, int i10) {
        Object next;
        boolean z2;
        cn.f fVar = new cn.f(m.z0(m.z0(k9.a.B(this), CellLayout$getFolderChildAt$$inlined$filterIsInstance$1.INSTANCE), C02411.INSTANCE));
        while (fVar.hasNext()) {
            next = fVar.next();
            FolderIconView folderIconView = (FolderIconView) next;
            ViewGroup.LayoutParams layoutParams = folderIconView.getLayoutParams();
            gi.k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
            if (((LayoutParams) layoutParams).getCellX() == i6) {
                ViewGroup.LayoutParams layoutParams2 = folderIconView.getLayoutParams();
                gi.k.k(layoutParams2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
                if (((LayoutParams) layoutParams2).getCellY() == i10) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            } else {
                z2 = false;
            }
            if (z2) {
                return (FolderIconView) next;
            }
        }
        next = null;
        return (FolderIconView) next;
    }

    public final FastRecyclerView getFrViewTypeParent() {
        for (ViewParent parent = getParent(); parent != null; parent = parent.getParent()) {
            if (parent instanceof FastRecyclerView) {
                return (FastRecyclerView) parent;
            }
        }
        return null;
    }

    public final GridOccupancy getOccupied() {
        return this.occupied;
    }

    public final um.c getOnDropViewToCellFinished() {
        return this.onDropViewToCellFinished;
    }

    public int getPageIndex() {
        return this.pageIndex;
    }

    public final int getRank(View view) {
        gi.k.m(view, "view");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        int cellY = ((LayoutParams) layoutParams).getCellY() * this.cellX;
        ViewGroup.LayoutParams layoutParams2 = view.getLayoutParams();
        gi.k.k(layoutParams2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        return ((LayoutParams) layoutParams2).getCellX() + cellY;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public void initAccessibilityMoveOperator(IconView iconView) {
        gi.k.m(iconView, "iconView");
    }

    public final boolean isOccupied(int i6, int i10, int i11, int i12) {
        return this.occupied.isOccupied(i6, i10, i11, i12);
    }

    public final boolean isRtl() {
        return this.isRtl;
    }

    public final void layoutChild(View view) {
        gi.k.m(view, "child");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        LayoutParams layoutParams2 = (LayoutParams) layoutParams;
        layoutParams2.setup(this.cellWidth, this.cellHeight, this.cellX, this.isRtl);
        int x2 = layoutParams2.getX();
        int y2 = layoutParams2.getY();
        view.layout(x2, y2, ((ViewGroup.MarginLayoutParams) layoutParams2).width + x2, ((ViewGroup.MarginLayoutParams) layoutParams2).height + y2);
    }

    public void moveToOutside(IconView iconView, boolean z2) {
        gi.k.m(iconView, "iconView");
    }

    public void onDrag(DragEvent dragEvent, Point point) {
        gi.k.m(dragEvent, "event");
        gi.k.m(point, "diffPoint");
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        gi.k.m(canvas, "canvas");
        super.onDraw(canvas);
        Drawable drawable = this.editGuideDrawable;
        if (!(drawable != null && drawable.getAlpha() == 0)) {
            if (!(this.editGuideAlpha == 0.0f)) {
                drawEditGuideView(canvas);
            }
        }
        DragOutlinePresenter showOutlinePresenter = this.dragOutlineProvider.getShowOutlinePresenter();
        if (showOutlinePresenter != null) {
            showOutlinePresenter.update(canvas);
        }
        DragOutlinePresenter hideOutlinePresenter = this.dragOutlineProvider.getHideOutlinePresenter();
        if (hideOutlinePresenter != null) {
            hideOutlinePresenter.update(canvas);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        calculateCellSize$default(this, 0, 0, 3, null);
        int childCount = getChildCount();
        for (int i13 = 0; i13 < childCount; i13++) {
            View childAt = getChildAt(i13);
            if (childAt != null && childAt.getVisibility() != 8) {
                layoutChild(childAt);
            }
        }
    }

    @Override // android.view.View
    public void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
        int size = View.MeasureSpec.getSize(i6);
        int size2 = View.MeasureSpec.getSize(i10);
        int paddingRight = size - (getPaddingRight() + getPaddingLeft());
        int paddingBottom = size2 - (getPaddingBottom() + getPaddingTop());
        if (this.cellLayoutWidth != paddingRight || this.cellLayoutHeight != paddingBottom) {
            calculateCellSize(paddingRight, paddingBottom);
        }
        int childCount = getChildCount();
        for (int i11 = 0; i11 < childCount; i11++) {
            View childAt = getChildAt(i11);
            if (childAt.getVisibility() != 8) {
                measureChild(childAt);
            }
        }
    }

    public final n pullNextPage(DragEvent dragEvent, Point point) {
        gi.k.m(dragEvent, "event");
        gi.k.m(point, "point");
        FastRecyclerView frViewTypeParent = getFrViewTypeParent();
        if (frViewTypeParent == null) {
            return null;
        }
        int pageIndex = getPageIndex();
        float f10 = getResources().getFloat(R.dimen.hint_page_scroll_zone) * getWidth();
        if (frViewTypeParent.isNextPageValid()) {
            LogTagBuildersKt.info(this, "pullNextPage() return by " + frViewTypeParent.isNextPageValid());
        } else if (frViewTypeParent.isVisibleScreen(pageIndex)) {
            if ((dragEvent.getX() > getWidth() - f10 || point.x > getWidth() - f10) && canDragToRightPage(pageIndex, frViewTypeParent.getPageCount(), frViewTypeParent)) {
                frViewTypeParent.animatePullingPages(pageIndex + (this.isRtl ? -1 : 1));
            } else if ((dragEvent.getX() < f10 || point.x < f10) && canDragToLeftPage(pageIndex, frViewTypeParent.getPageCount(), frViewTypeParent)) {
                frViewTypeParent.animatePullingPages(pageIndex + (this.isRtl ? 1 : -1));
            }
        } else {
            frViewTypeParent.animatePullingPages(pageIndex);
        }
        return n.f17980a;
    }

    public final void removeItem(int i6, int i10, int i11, int i12) {
        if (isOccupied$default(this, i6, i10, 0, 0, 12, null)) {
            removeView(getChildAt(i6, i10));
            this.occupied.markCells(i6, i10, i11, i12, false);
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public void removeView(View view) {
        ViewGroup.LayoutParams layoutParams;
        if (view != null && (layoutParams = view.getLayoutParams()) != null && (layoutParams instanceof LayoutParams)) {
            LayoutParams layoutParams2 = (LayoutParams) layoutParams;
            if (!layoutParams2.isNonOccupancy()) {
                this.occupied.markCells(layoutParams2.getCellX(), layoutParams2.getCellY(), layoutParams2.getCellHSpan(), layoutParams2.getCellVSpan(), false);
                int cellX = layoutParams2.getCellX();
                int cellY = layoutParams2.getCellY();
                int id2 = view.getId();
                StringBuilder sbS = android.support.v4.media.e.s("removeView = (", cellX, ",", cellY, ") id= ");
                sbS.append(id2);
                LogTagBuildersKt.info(this, sbS.toString());
            }
        }
        super.removeView(view);
    }

    public final void setAccessibilityMoveOperator(AccessibilityMoveOperator accessibilityMoveOperator) {
        this.accessibilityMoveOperator = accessibilityMoveOperator;
    }

    public final n setBackgroundAlpha(float f10, boolean z2) {
        final Drawable background = getBackground();
        if (background == null) {
            return null;
        }
        if (!(this.cellLayoutBackgroundAlpha == f10)) {
            this.cellLayoutBackgroundAlpha = f10;
            int i6 = (int) (f10 * ScoverState.TYPE_NFC_SMART_COVER);
            if (z2) {
                ObjectAnimator objectAnimatorOfInt = ObjectAnimator.ofInt(background, LauncherAnimUtils.INSTANCE.getDRAWABLE_ALPHA(), i6);
                objectAnimatorOfInt.setDuration(300L);
                objectAnimatorOfInt.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.CellLayout$setBackgroundAlpha$lambda$16$lambda$15$$inlined$doOnEnd$1
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationCancel(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        gi.k.m(animator, "animator");
                        background.setAlpha((int) (this.cellLayoutBackgroundAlpha * ScoverState.TYPE_NFC_SMART_COVER));
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationRepeat(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationStart(Animator animator) {
                        gi.k.m(animator, "animator");
                    }
                });
                objectAnimatorOfInt.start();
            } else {
                background.setAlpha(i6);
            }
        }
        return n.f17980a;
    }

    public final void setCellHeight(int i6) {
        this.cellHeight = i6;
    }

    public final void setCellLayoutHeight(int i6) {
        this.cellLayoutHeight = i6;
    }

    public final void setCellLayoutWidth(int i6) {
        this.cellLayoutWidth = i6;
    }

    public final void setCellSize(int i6, int i10) {
        this.cellWidth = i6;
        this.cellHeight = i10;
    }

    public final void setCellWidth(int i6) {
        this.cellWidth = i6;
    }

    public final void setCellX(int i6) {
        this.cellX = i6;
    }

    public final void setCellY(int i6) {
        this.cellY = i6;
    }

    public final void setDragOutlineProvider(DragOutlineProvider dragOutlineProvider) {
        gi.k.m(dragOutlineProvider, "<set-?>");
        this.dragOutlineProvider = dragOutlineProvider;
    }

    public final n setEditGuideVisible(int i6, boolean z2) {
        final Drawable drawable = this.editGuideDrawable;
        if (drawable == null) {
            return null;
        }
        float f10 = i6 == 0 ? 0.5f : 0.0f;
        if (!(this.editGuideAlpha == f10)) {
            this.editGuideAlpha = f10;
            final int i10 = (int) (f10 * ScoverState.TYPE_NFC_SMART_COVER);
            if (z2) {
                ObjectAnimator objectAnimatorOfInt = ObjectAnimator.ofInt(drawable, this.alphaAnimator, i10);
                gi.k.l(objectAnimatorOfInt, "setEditGuideVisible$lambda$19$lambda$18");
                objectAnimatorOfInt.addListener(new Animator.AnimatorListener() { // from class: com.honeyspace.ui.common.CellLayout$setEditGuideVisible$lambda$19$lambda$18$$inlined$doOnEnd$1
                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationCancel(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationEnd(Animator animator) {
                        gi.k.m(animator, "animator");
                        drawable.setAlpha(i10);
                        this.invalidate();
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationRepeat(Animator animator) {
                        gi.k.m(animator, "animator");
                    }

                    @Override // android.animation.Animator.AnimatorListener
                    public void onAnimationStart(Animator animator) {
                        gi.k.m(animator, "animator");
                    }
                });
                objectAnimatorOfInt.setDuration(300L);
                objectAnimatorOfInt.start();
            } else {
                drawable.setAlpha(i10);
                invalidate();
            }
        }
        return n.f17980a;
    }

    public final void setGridSize(int i6, int i10) {
        if (i6 <= 0 || i10 <= 0) {
            return;
        }
        this.cellX = i6;
        this.cellY = i10;
        this.occupied = new GridOccupancy(i6, i10);
        calculateCellSize$default(this, 0, 0, 3, null);
        requestLayout();
    }

    public final void setIsBounceNeeded(boolean z2) {
        this.isBounceNeeded = z2;
    }

    public final void setOccupied(GridOccupancy gridOccupancy) {
        gi.k.m(gridOccupancy, "<set-?>");
        this.occupied = gridOccupancy;
    }

    public final void setOnDropViewToCellFinished(um.c cVar) {
        this.onDropViewToCellFinished = cVar;
    }

    public /* synthetic */ CellLayout(Context context, AttributeSet attributeSet, int i6, kotlin.jvm.internal.f fVar) {
        this(context, (i6 & 2) != 0 ? null : attributeSet);
    }

    public void addItem(View view, int i6, int i10, int i11, int i12) {
        gi.k.m(view, "view");
        StringBuilder sbS = android.support.v4.media.e.s("addItem width = ", this.cellLayoutWidth, ", height = ", this.cellLayoutHeight, ", (");
        i4.e.u(sbS, i6, ", ", i10, ") spanX = ");
        i4.e.u(sbS, i11, ", spanY = ", i12, "view = ");
        sbS.append(view);
        LogTagBuildersKt.info(this, sbS.toString());
        if (isOccupied$default(this, i6, i10, 0, 0, 12, null)) {
            LogTagBuildersKt.info(this, "addItem already occupied");
            return;
        }
        try {
            addView(view, -1, createLayoutParams(view, i6, i10, i11, i12));
            LogTagBuildersKt.info(this, android.support.v4.media.e.n("addItem = (", i6, ", ", i10, ")"));
            this.occupied.markCells(i6, i10, i11, i12, true);
        } catch (IllegalStateException e3) {
            LogTagBuildersKt.errorInfo(this, "addItem " + view + " " + e3);
        }
    }

    public final int getCellX(View view) {
        gi.k.m(view, "view");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        return ((LayoutParams) layoutParams).getCellX();
    }

    public final int getCellY(View view) {
        gi.k.m(view, "view");
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        return ((LayoutParams) layoutParams).getCellY();
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CellLayout(Context context, AttributeSet attributeSet) {
        Drawable drawableNewDrawable;
        super(context, attributeSet);
        gi.k.m(context, "context");
        this.tag = "CellLayout";
        this.cellX = 4;
        this.cellY = 5;
        this.cellWidth = 100;
        this.cellHeight = 100;
        this.occupied = new GridOccupancy(4, 5);
        this.alphaAnimator = new IntProperty<Drawable>() { // from class: com.honeyspace.ui.common.CellLayout$alphaAnimator$1
            {
                super("drawableAlpha");
            }

            @Override // android.util.Property
            public Integer get(Drawable drawable) {
                gi.k.m(drawable, "drawable");
                return Integer.valueOf(drawable.getAlpha());
            }

            @Override // android.util.IntProperty
            public void setValue(Drawable drawable, int i6) {
                gi.k.m(drawable, "drawable");
                drawable.setAlpha(i6);
                this.this$0.invalidate();
            }
        };
        this.dragOutlineProvider = new DragOutlineProvider();
        this.isRtl = getResources().getConfiguration().getLayoutDirection() == 1;
        this.accessibilityUtils$delegate = gi.k.G(new CellLayout$accessibilityUtils$2(context));
        Drawable drawable = getResources().getDrawable(R.drawable.bg_celllayout);
        drawable.setAlpha(0);
        setBackground(drawable);
        Drawable drawableMutate = null;
        Drawable.ConstantState constantState = getResources().getDrawable(R.drawable.edit_guide, null).getConstantState();
        if (constantState != null && (drawableNewDrawable = constantState.newDrawable()) != null) {
            drawableMutate = drawableNewDrawable.mutate();
        }
        if (drawableMutate != null) {
            drawableMutate.setAlpha(0);
        }
        this.editGuideDrawable = drawableMutate;
    }

    public final void addViewToCellWithAnimation(final View view, float f10, float f11, final int i6, final int i10, int i11, int i12, final boolean z2) {
        double d3;
        double d5;
        gi.k.m(view, "view");
        addItem(view, i6, i10, i11, i12);
        if (this.isRtl) {
            d3 = this.cellWidth;
            d5 = (this.cellX - i6) - i11;
        } else {
            d3 = this.cellWidth;
            d5 = i6;
        }
        float f12 = f11 - ((int) (((((double) i12) * 0.5d) + ((double) i10)) * ((double) this.cellHeight)));
        view.setVisibility(0);
        ObjectAnimator objectAnimatorOfPropertyValuesHolder = ObjectAnimator.ofPropertyValuesHolder(view, PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_X, f10 - ((int) (((((double) i11) * 0.5d) + d5) * d3)), 0.0f), PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_Y, f12, 0.0f));
        objectAnimatorOfPropertyValuesHolder.setDuration(230L);
        objectAnimatorOfPropertyValuesHolder.addListener(new AnimatorListenerAdapter() { // from class: com.honeyspace.ui.common.CellLayout.addViewToCellWithAnimation.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                gi.k.m(animator, "animation");
                super.onAnimationEnd(animator);
                if (!z2) {
                    View view2 = view;
                    if ((view2 instanceof IconView) && ((IconView) view2).isRunningBounceAnimation()) {
                        ((IconView) view).stopBounceAnimation();
                        return;
                    }
                    return;
                }
                if (this.isBounceNeeded && gi.k.d(view, this.getChildAt(i6, i10))) {
                    View view3 = view;
                    if (!(view3 instanceof IconView) || ((IconView) view3).isRunningBounceAnimation()) {
                        return;
                    }
                    ((IconView) view).startBounceAnimation(false);
                }
            }
        });
        objectAnimatorOfPropertyValuesHolder.start();
    }

    public final void dropViewToCell(View view, float f10, float f11, int i6, int i10, int i11, int i12, Point point) {
        float f12;
        Point iconCenterPoint;
        Point iconCenterPoint2;
        gi.k.m(view, "view");
        addItem(view, i6, i10, i11, i12);
        boolean z2 = view instanceof IconView;
        IconView iconView = z2 ? (IconView) view : null;
        int width = (iconView == null || (iconCenterPoint2 = getIconCenterPoint(iconView, this.cellWidth, this.cellHeight)) == null) ? view.getWidth() / 2 : iconCenterPoint2.x;
        IconView iconView2 = z2 ? (IconView) view : null;
        Point point2 = new Point(width, (iconView2 == null || (iconCenterPoint = getIconCenterPoint(iconView2, this.cellWidth, this.cellHeight)) == null) ? view.getHeight() / 2 : iconCenterPoint.y);
        if (this.isRtl) {
            f12 = (((this.cellX - i6) - i11) * this.cellWidth) + (point != null ? point.x : point2.x);
        } else {
            f12 = (this.cellWidth * i6) + (point != null ? point.x : point2.x);
        }
        float f13 = f10 - f12;
        float f14 = f11 - ((this.cellHeight * i10) + (point != null ? point.y : point2.y));
        int i13 = 0;
        view.setVisibility(0);
        q qVar = new q(new p());
        r rVar = new r();
        rVar.b(200.0f);
        rVar.a(0.78f);
        qVar.f1943s = rVar;
        qVar.e(0.002f);
        qVar.b(new b(view, f13, f14, i13));
        qVar.a(new c(this, view, i13));
        qVar.g(1.0f);
        qVar.k(0.0f);
    }

    public static final class LayoutParams extends ViewGroup.MarginLayoutParams {
        private int cellHSpan;
        private int cellVSpan;
        private int cellX;
        private int cellY;
        private Rect inset;
        private boolean isLockedToGrid;
        private boolean isNonOccupancy;
        private ResizeResult resizeResult;
        private int tmpCellX;
        private int tmpCellY;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        private int f6490x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        private int f6491y;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public LayoutParams(LayoutParams layoutParams) {
            super((ViewGroup.MarginLayoutParams) layoutParams);
            gi.k.m(layoutParams, SALoggingUtils.SA_SOURCE);
            this.cellHSpan = 1;
            this.cellVSpan = 1;
            this.isLockedToGrid = true;
            this.cellX = layoutParams.cellX;
            this.cellY = layoutParams.cellY;
            this.cellHSpan = layoutParams.cellHSpan;
            this.cellVSpan = layoutParams.cellVSpan;
            this.resizeResult = layoutParams.resizeResult;
            this.inset = layoutParams.inset;
            this.isNonOccupancy = layoutParams.isNonOccupancy;
        }

        public final int getCellHSpan() {
            return this.cellHSpan;
        }

        public final int getCellVSpan() {
            return this.cellVSpan;
        }

        public final int getCellX() {
            return this.cellX;
        }

        public final int getCellY() {
            return this.cellY;
        }

        public final Rect getInset() {
            return this.inset;
        }

        public final ResizeResult getResizeResult() {
            return this.resizeResult;
        }

        public final int getTmpCellX() {
            return this.tmpCellX;
        }

        public final int getTmpCellY() {
            return this.tmpCellY;
        }

        public final int getX() {
            return this.f6490x;
        }

        public final int getY() {
            return this.f6491y;
        }

        public final boolean isLockedToGrid() {
            return this.isLockedToGrid;
        }

        public final boolean isNonOccupancy() {
            return this.isNonOccupancy;
        }

        public final void setCellHSpan(int i6) {
            this.cellHSpan = i6;
        }

        public final void setCellVSpan(int i6) {
            this.cellVSpan = i6;
        }

        public final void setCellX(int i6) {
            this.cellX = i6;
        }

        public final void setCellY(int i6) {
            this.cellY = i6;
        }

        public final void setInset(Rect rect) {
            this.inset = rect;
        }

        public final void setLockedToGrid(boolean z2) {
            this.isLockedToGrid = z2;
        }

        public final void setNonOccupancy(boolean z2) {
            this.isNonOccupancy = z2;
        }

        public final void setResizeResult(ResizeResult resizeResult) {
            this.resizeResult = resizeResult;
        }

        public final void setTmpCellX(int i6) {
            this.tmpCellX = i6;
        }

        public final void setTmpCellY(int i6) {
            this.tmpCellY = i6;
        }

        public final void setX(int i6) {
            this.f6490x = i6;
        }

        public final void setY(int i6) {
            this.f6491y = i6;
        }

        public final void setup(int i6, int i10, int i11, boolean z2) {
            if (this.isLockedToGrid) {
                int i12 = this.cellHSpan;
                int i13 = this.cellVSpan;
                int i14 = this.cellX;
                int i15 = this.cellY;
                if (z2) {
                    i14 = (i11 - i14) - i12;
                }
                int i16 = i12 * i6;
                int i17 = i12 - 1;
                int i18 = ((ViewGroup.MarginLayoutParams) this).leftMargin;
                ((ViewGroup.MarginLayoutParams) this).width = ((i16 + i17) - i18) - ((ViewGroup.MarginLayoutParams) this).rightMargin;
                int i19 = i13 * i10;
                int i20 = i13 - 1;
                int i21 = ((ViewGroup.MarginLayoutParams) this).topMargin;
                ((ViewGroup.MarginLayoutParams) this).height = ((i19 + i20) - i21) - ((ViewGroup.MarginLayoutParams) this).bottomMargin;
                this.f6490x = (i14 * i6) + i18;
                this.f6491y = (i15 * i10) + i21;
                ResizeResult resizeResult = this.resizeResult;
                if (resizeResult != null) {
                    ((ViewGroup.MarginLayoutParams) this).width = ((resizeResult.getWidth() + i17) - ((ViewGroup.MarginLayoutParams) this).leftMargin) - ((ViewGroup.MarginLayoutParams) this).rightMargin;
                    ResizeResult resizeResult2 = this.resizeResult;
                    gi.k.j(resizeResult2);
                    ((ViewGroup.MarginLayoutParams) this).height = ((resizeResult2.getHeight() + i20) - ((ViewGroup.MarginLayoutParams) this).topMargin) - ((ViewGroup.MarginLayoutParams) this).bottomMargin;
                }
                Rect rect = this.inset;
                if (rect != null) {
                    int i22 = this.f6490x;
                    int i23 = rect.left;
                    this.f6490x = i22 - i23;
                    int i24 = this.f6491y;
                    int i25 = rect.top;
                    this.f6491y = i24 - i25;
                    ((ViewGroup.MarginLayoutParams) this).width = i23 + rect.right + ((ViewGroup.MarginLayoutParams) this).width;
                    ((ViewGroup.MarginLayoutParams) this).height = i25 + rect.bottom + ((ViewGroup.MarginLayoutParams) this).height;
                }
            }
        }

        public /* synthetic */ LayoutParams(int i6, int i10, int i11, int i12, ResizeResult resizeResult, Rect rect, boolean z2, int i13, kotlin.jvm.internal.f fVar) {
            this(i6, i10, i11, i12, (i13 & 16) != 0 ? null : resizeResult, (i13 & 32) != 0 ? null : rect, (i13 & 64) != 0 ? false : z2);
        }

        public LayoutParams(int i6, int i10, int i11, int i12, ResizeResult resizeResult, Rect rect, boolean z2) {
            super(-1, -1);
            this.isLockedToGrid = true;
            this.cellX = i6;
            this.cellY = i10;
            this.cellHSpan = i11;
            this.cellVSpan = i12;
            this.resizeResult = resizeResult;
            this.inset = rect;
            this.isNonOccupancy = z2;
        }
    }
}
