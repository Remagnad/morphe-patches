package com.honeyspace.ui.honeypots.stackedwidget.presentation;

import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.PointF;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.recyclerview.widget.t2;
import bd.c;
import cd.e;
import cd.g;
import cn.f;
import cn.m;
import cn.n;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.transition.AnimatableWidgetView;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.R;
import com.honeyspace.ui.common.ScreenManagerUtil;
import com.honeyspace.ui.common.Scrollable;
import com.honeyspace.ui.common.ScrollableHomeItem;
import com.honeyspace.ui.common.drag.DragOutlineGenerator;
import com.honeyspace.ui.common.drag.OutlineBitmapProvider;
import com.honeyspace.ui.common.widget.CheckLongPressHelper;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.common.widget.HoneyAppWidgetProviderInfo;
import com.honeyspace.ui.common.widget.ResizeResult;
import com.honeyspace.ui.common.widget.SpannableView;
import com.honeyspace.ui.common.widget.WidgetDropAcceptable;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import fd.b;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.CancellationException;
import jc.c0;
import k9.a;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class StackedWidgetContainer extends FrameLayout implements LogTag, View.OnLongClickListener, WidgetDropAcceptable, ScrollableHomeItem, SpannableView, Scrollable, OutlineBitmapProvider, AnimatableWidgetView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneyScreenManager f7087e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f7088h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final StackedWidgetContainer f7089i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f7090j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f7091k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f7092l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f7093m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final CheckLongPressHelper f7094n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f7095o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public PointF f7096p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public float f7097q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public WidgetSizeUtil f7098r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final float f7099s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public StackedWidgetContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7087e = ScreenManagerUtil.INSTANCE.getScreenManager(context);
        this.f7088h = "StackedWidgetContainer";
        this.f7089i = this;
        this.f7090j = getContainerId();
        this.f7091k = getContainerId();
        this.f7092l = true;
        this.f7093m = 1;
        this.f7094n = new CheckLongPressHelper(this, this);
        this.f7095o = ViewConfiguration.get(context).getScaledTouchSlop();
        this.f7096p = new PointF();
        this.f7097q = 1.0f;
        this.f7099s = context.getResources().getDimension(R.dimen.enforced_rounded_corner_max_radius);
    }

    public static HoneyAppWidgetHostView a(StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView) {
        Object next;
        View childAt = stackedWidgetFastRecyclerView.getChildAt(stackedWidgetFastRecyclerView.getCurrentPage());
        ViewGroup viewGroup = childAt instanceof ViewGroup ? (ViewGroup) childAt : null;
        if (viewGroup == null) {
            return null;
        }
        Iterator it = a.B(viewGroup).iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!(((View) next) instanceof HoneyAppWidgetHostView));
        if (next instanceof HoneyAppWidgetHostView) {
            return (HoneyAppWidgetHostView) next;
        }
        return null;
    }

    private final float getWidgetResizeScale() {
        if (!(getLayoutParams() instanceof CellLayout.LayoutParams)) {
            return 1.0f;
        }
        WidgetSizeUtil widgetSizeUtil = getWidgetSizeUtil();
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        int cellHSpan = ((CellLayout.LayoutParams) layoutParams).getCellHSpan();
        ViewGroup.LayoutParams layoutParams2 = getLayoutParams();
        k.k(layoutParams2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams");
        return widgetSizeUtil.getWidgetResizeResult(cellHSpan, ((CellLayout.LayoutParams) layoutParams2).getCellHSpan()).getScaleToResize();
    }

    public final void b(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action == 0) {
            this.f7096p = new PointF(motionEvent.getX(), motionEvent.getY());
            this.f7097q = getWidgetResizeScale();
        } else if (action == 2 && ((int) Math.hypot(this.f7096p.x - motionEvent.getX(), this.f7096p.y - motionEvent.getY())) >= this.f7095o * this.f7097q) {
            this.f7094n.cancelLongPress();
            this.f7096p = new PointF(motionEvent.getX(), motionEvent.getY());
        }
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public final void beginDeferringUpdates() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        HoneyAppWidgetHostView honeyAppWidgetHostViewA;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null || (honeyAppWidgetHostViewA = a(stackedWidgetFastRecyclerView)) == null) {
            return;
        }
        honeyAppWidgetHostViewA.beginDeferringUpdates();
    }

    @Override // android.view.View
    public final void cancelLongPress() {
        super.cancelLongPress();
        this.f7094n.cancelLongPress();
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void cancelScroll() {
        Scrollable.DefaultImpls.cancelScroll(this);
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public final void endDeferringUpdates() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        HoneyAppWidgetHostView honeyAppWidgetHostViewA;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null || (honeyAppWidgetHostViewA = a(stackedWidgetFastRecyclerView)) == null) {
            return;
        }
        honeyAppWidgetHostViewA.endDeferringUpdates();
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public final View findBackground() {
        return AnimatableWidgetView.DefaultImpls.findBackground(this);
    }

    @Override // com.honeyspace.ui.common.drag.OutlineBitmapProvider
    public Point getCenterPosition() {
        return new Point(getMeasuredWidth() / 2, getMeasuredHeight() / 2);
    }

    @Override // com.honeyspace.ui.common.widget.WidgetDropAcceptable
    public int getContainerId() {
        StackedWidgetViewModel stackedWidgetViewModel;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetViewModel = cVar.f3758j) == null) {
            return -1;
        }
        return stackedWidgetViewModel.f7145r;
    }

    @Override // com.honeyspace.sdk.transition.SearchableView
    public int getContainerItemId() {
        return this.f7090j;
    }

    @Override // com.honeyspace.ui.common.widget.WidgetDropAcceptable
    public int getDropTargetType() {
        return this.f7093m;
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public float getEnforcedCornerRadius() {
        return this.f7099s;
    }

    @Override // com.honeyspace.sdk.transition.SearchableView
    public int getItemId() {
        return this.f7091k;
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public int getMaxSpanX() {
        StackedWidgetViewModel stackedWidgetViewModel;
        Integer num;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetViewModel = cVar.f3758j) == null) {
            return 0;
        }
        ArrayList arrayList = stackedWidgetViewModel.w;
        ArrayList arrayList2 = new ArrayList(n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((e) it.next()).f4533b);
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj : arrayList2) {
            if (obj instanceof HoneyAppWidgetHostView) {
                arrayList3.add(obj);
            }
        }
        Iterator it2 = arrayList3.iterator();
        if (it2.hasNext()) {
            Integer numValueOf = Integer.valueOf(((HoneyAppWidgetHostView) it2.next()).getMaxSpanX());
            while (it2.hasNext()) {
                Integer numValueOf2 = Integer.valueOf(((HoneyAppWidgetHostView) it2.next()).getMaxSpanX());
                if (numValueOf.compareTo(numValueOf2) > 0) {
                    numValueOf = numValueOf2;
                }
            }
            num = numValueOf;
        } else {
            num = null;
        }
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public int getMaxSpanY() {
        StackedWidgetViewModel stackedWidgetViewModel;
        Integer num;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetViewModel = cVar.f3758j) == null) {
            return 0;
        }
        ArrayList arrayList = stackedWidgetViewModel.w;
        ArrayList arrayList2 = new ArrayList(n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((e) it.next()).f4533b);
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj : arrayList2) {
            if (obj instanceof HoneyAppWidgetHostView) {
                arrayList3.add(obj);
            }
        }
        Iterator it2 = arrayList3.iterator();
        if (it2.hasNext()) {
            Integer numValueOf = Integer.valueOf(((HoneyAppWidgetHostView) it2.next()).getMaxSpanY());
            while (it2.hasNext()) {
                Integer numValueOf2 = Integer.valueOf(((HoneyAppWidgetHostView) it2.next()).getMaxSpanY());
                if (numValueOf.compareTo(numValueOf2) > 0) {
                    numValueOf = numValueOf2;
                }
            }
            num = numValueOf;
        } else {
            num = null;
        }
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public int getMinSpanX() {
        StackedWidgetViewModel stackedWidgetViewModel;
        Integer num;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetViewModel = cVar.f3758j) == null) {
            return 0;
        }
        ArrayList arrayList = stackedWidgetViewModel.w;
        ArrayList arrayList2 = new ArrayList(n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((e) it.next()).f4533b);
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj : arrayList2) {
            if (obj instanceof HoneyAppWidgetHostView) {
                arrayList3.add(obj);
            }
        }
        Iterator it2 = arrayList3.iterator();
        if (it2.hasNext()) {
            Integer numValueOf = Integer.valueOf(((HoneyAppWidgetHostView) it2.next()).getMinSpanX());
            while (it2.hasNext()) {
                Integer numValueOf2 = Integer.valueOf(((HoneyAppWidgetHostView) it2.next()).getMinSpanX());
                if (numValueOf.compareTo(numValueOf2) < 0) {
                    numValueOf = numValueOf2;
                }
            }
            num = numValueOf;
        } else {
            num = null;
        }
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public int getMinSpanY() {
        StackedWidgetViewModel stackedWidgetViewModel;
        Integer num;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetViewModel = cVar.f3758j) == null) {
            return 0;
        }
        ArrayList arrayList = stackedWidgetViewModel.w;
        ArrayList arrayList2 = new ArrayList(n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((e) it.next()).f4533b);
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj : arrayList2) {
            if (obj instanceof HoneyAppWidgetHostView) {
                arrayList3.add(obj);
            }
        }
        Iterator it2 = arrayList3.iterator();
        if (it2.hasNext()) {
            Integer numValueOf = Integer.valueOf(((HoneyAppWidgetHostView) it2.next()).getMinSpanY());
            while (it2.hasNext()) {
                Integer numValueOf2 = Integer.valueOf(((HoneyAppWidgetHostView) it2.next()).getMinSpanY());
                if (numValueOf.compareTo(numValueOf2) < 0) {
                    numValueOf = numValueOf2;
                }
            }
            num = numValueOf;
        } else {
            num = null;
        }
        if (num != null) {
            return num.intValue();
        }
        return 0;
    }

    @Override // com.honeyspace.ui.common.drag.OutlineBitmapProvider
    public final Bitmap getOutlineBitmap(int i6) {
        if (getMeasuredHeight() <= 0 || getMeasuredWidth() <= 0) {
            return null;
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(getMeasuredWidth(), getMeasuredHeight(), Bitmap.Config.ARGB_8888);
        k.l(bitmapCreateBitmap, "createBitmap(measuredWid… Bitmap.Config.ARGB_8888)");
        draw(new Canvas(bitmapCreateBitmap));
        return DragOutlineGenerator.INSTANCE.createWidgetDragOutline(i6, getContext().getResources().getDimensionPixelSize(R.dimen.app_widget_drag_preview_radius), getContext().getResources().getDisplayMetrics().density, bitmapCreateBitmap);
    }

    @Override // com.honeyspace.ui.common.drag.OutlineBitmapProvider
    public final Bitmap getRequestedSizeOutlineBitmap(int i6, int i10, int i11) {
        return OutlineBitmapProvider.DefaultImpls.getRequestedSizeOutlineBitmap(this, i6, i10, i11);
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public float getScaleToResize() {
        return 1.0f;
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public ArrayList<Integer> getSmartSuggestionWidgetIds() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        ArrayList<Integer> arrayList = new ArrayList<>();
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar != null && (stackedWidgetFastRecyclerView = cVar.f3756h) != null) {
            for (View view : a.B(stackedWidgetFastRecyclerView)) {
                ViewGroup viewGroup = view instanceof ViewGroup ? (ViewGroup) view : null;
                if (viewGroup != null) {
                    f fVar = new f(m.z0(a.B(viewGroup), c0.f15206m));
                    while (fVar.hasNext()) {
                        arrayList.addAll(((HoneyAppWidgetHostView) fVar.next()).getSmartSuggestionWidgetIds());
                    }
                }
            }
        }
        return arrayList;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7088h;
    }

    @Override // com.honeyspace.ui.common.widget.WidgetDropAcceptable, com.honeyspace.ui.common.widget.SpannableView
    public View getView() {
        return this.f7089i;
    }

    public final WidgetSizeUtil getWidgetSizeUtil() {
        WidgetSizeUtil widgetSizeUtil = this.f7098r;
        if (widgetSizeUtil != null) {
            return widgetSizeUtil;
        }
        k.Z("widgetSizeUtil");
        throw null;
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public final boolean hasEnforcedCornerRadius() {
        return getClipToOutline();
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void hideIndicator() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) {
            return;
        }
        stackedWidgetFastRecyclerView.d();
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final boolean isChildItemScrolling() {
        return Scrollable.DefaultImpls.isChildItemScrolling(this);
    }

    @Override // com.honeyspace.ui.common.ScrollableHomeItem
    public final boolean isCurrentWidgetVerticallyScrollable() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        HoneyAppWidgetHostView honeyAppWidgetHostViewA;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null || (honeyAppWidgetHostViewA = a(stackedWidgetFastRecyclerView)) == null) {
            return false;
        }
        return honeyAppWidgetHostViewA.isScrollable();
    }

    @Override // com.honeyspace.ui.common.widget.WidgetDropAcceptable
    public final boolean isDropAcceptable() {
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null) {
            return false;
        }
        StackedWidgetViewModel stackedWidgetViewModel = cVar.f3758j;
        return k.d(stackedWidgetViewModel != null ? Boolean.valueOf(stackedWidgetViewModel.j()) : null, Boolean.TRUE);
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public final boolean isHorizontallyResizable(int i6) {
        StackedWidgetViewModel stackedWidgetViewModel;
        c cVar = (c) DataBindingUtil.getBinding(this);
        boolean z2 = false;
        if (cVar == null || (stackedWidgetViewModel = cVar.f3758j) == null) {
            return false;
        }
        ArrayList arrayList = stackedWidgetViewModel.w;
        ArrayList arrayList2 = new ArrayList(n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((e) it.next()).f4533b);
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj : arrayList2) {
            if (obj instanceof HoneyAppWidgetHostView) {
                arrayList3.add(obj);
            }
        }
        if (!arrayList3.isEmpty()) {
            Iterator it2 = arrayList3.iterator();
            while (it2.hasNext()) {
                if (!((HoneyAppWidgetHostView) it2.next()).isHorizontallyResizable(i6)) {
                    z2 = true;
                    break;
                }
            }
        }
        return !z2;
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final boolean isScrolling() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) {
            return false;
        }
        return stackedWidgetFastRecyclerView.isPageScrolling() || stackedWidgetFastRecyclerView.isScrollingForLooping();
    }

    @Override // com.honeyspace.sdk.transition.AnimatableWidgetView
    public final boolean isStackedWidget() {
        return this.f7092l;
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public final boolean isVerticallyResizable(int i6) {
        StackedWidgetViewModel stackedWidgetViewModel;
        c cVar = (c) DataBindingUtil.getBinding(this);
        boolean z2 = false;
        if (cVar == null || (stackedWidgetViewModel = cVar.f3758j) == null) {
            return false;
        }
        ArrayList arrayList = stackedWidgetViewModel.w;
        ArrayList arrayList2 = new ArrayList(n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((e) it.next()).f4533b);
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj : arrayList2) {
            if (obj instanceof HoneyAppWidgetHostView) {
                arrayList3.add(obj);
            }
        }
        if (!arrayList3.isEmpty()) {
            Iterator it2 = arrayList3.iterator();
            while (it2.hasNext()) {
                if (!((HoneyAppWidgetHostView) it2.next()).isVerticallyResizable(i6)) {
                    z2 = true;
                    break;
                }
            }
        }
        return !z2;
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "ev");
        if (this.f7087e.isOnStateTransition()) {
            cancelLongPress();
            return true;
        }
        CheckLongPressHelper checkLongPressHelper = this.f7094n;
        checkLongPressHelper.onTouchEvent(motionEvent);
        b(motionEvent);
        return checkLongPressHelper.hasPerformedLongPress();
    }

    @Override // android.view.View.OnLongClickListener
    public final boolean onLongClick(View view) {
        return true;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        k.m(motionEvent, "ev");
        if (this.f7087e.isOnStateTransition()) {
            cancelLongPress();
            return true;
        }
        this.f7094n.onTouchEvent(motionEvent);
        b(motionEvent);
        return true;
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public final void reinflateChildrenWidgets() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) {
            return;
        }
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = stackedWidgetFastRecyclerView.getAdapter();
        k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetAdapter");
        b bVar = (b) adapter;
        ArrayList arrayList = bVar.f11032m;
        int size = arrayList.size();
        int i6 = 0;
        while (i6 < size) {
            Object obj = arrayList.get(i6);
            k.l(obj, "childItems[index]");
            e eVar = (e) obj;
            g gVar = bVar.f11031l;
            if (gVar != null) {
                ArrayList arrayList2 = bVar.f11034o;
                fd.a aVar = i6 >= arrayList2.size() ? null : (fd.a) arrayList2.get(i6);
                if (aVar != null) {
                    View view = eVar.f4533b;
                    HoneyAppWidgetHostView honeyAppWidgetHostView = view instanceof HoneyAppWidgetHostView ? (HoneyAppWidgetHostView) view : null;
                    AppWidgetProviderInfo appWidgetInfo = honeyAppWidgetHostView != null ? honeyAppWidgetHostView.getAppWidgetInfo() : null;
                    bVar.a(eVar, gVar, aVar, appWidgetInfo instanceof HoneyAppWidgetProviderInfo ? (HoneyAppWidgetProviderInfo) appWidgetInfo : null);
                }
            }
            i6++;
        }
    }

    @Override // com.honeyspace.sdk.transition.SearchableView
    public void setContainerItemId(int i6) {
        this.f7090j = i6;
    }

    @Override // com.honeyspace.sdk.transition.SearchableView
    public void setItemId(int i6) {
        this.f7091k = i6;
    }

    @Override // android.view.View
    public void setOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        this.f7094n.setOnLongClickListener(onLongClickListener);
        super.setOnLongClickListener(onLongClickListener);
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public final void setUpChildrenWidgetsForWallpaperPreview() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) {
            return;
        }
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = stackedWidgetFastRecyclerView.getAdapter();
        k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetAdapter");
        Iterator it = ((b) adapter).f11032m.iterator();
        while (it.hasNext()) {
            View view = ((e) it.next()).f4533b;
            HoneyAppWidgetHostView honeyAppWidgetHostView = view instanceof HoneyAppWidgetHostView ? (HoneyAppWidgetHostView) view : null;
            if (honeyAppWidgetHostView != null) {
                honeyAppWidgetHostView.setUpForWallpaperPreview();
            }
        }
    }

    public final void setWidgetSizeUtil(WidgetSizeUtil widgetSizeUtil) {
        k.m(widgetSizeUtil, "<set-?>");
        this.f7098r = widgetSizeUtil;
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void showAndHideIndicator() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) {
            return;
        }
        stackedWidgetFastRecyclerView.e();
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void showIndicator() {
        StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView;
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar == null || (stackedWidgetFastRecyclerView = cVar.f3756h) == null) {
            return;
        }
        stackedWidgetFastRecyclerView.updateCurrentPageScroll();
        stackedWidgetFastRecyclerView.f7117s.cancel();
        stackedWidgetFastRecyclerView.f7118t.cancel();
        stackedWidgetFastRecyclerView.getFrViewModel().updateIndicatorAlpha(0.0f);
        stackedWidgetFastRecyclerView.g();
        stackedWidgetFastRecyclerView.h();
        Job job = stackedWidgetFastRecyclerView.f7109k;
        if (job != null) {
            Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
        }
        stackedWidgetFastRecyclerView.f();
    }

    @Override // com.honeyspace.ui.common.Scrollable
    public final void skipScroll() {
        Scrollable.DefaultImpls.skipScroll(this);
    }

    @Override // com.honeyspace.ui.common.widget.SpannableView
    public final void updateWidgetSize(int i6, int i10, um.g gVar) {
        k.m(gVar, "resize");
        c cVar = (c) DataBindingUtil.getBinding(this);
        if (cVar != null) {
            StackedWidgetViewModel stackedWidgetViewModel = cVar.f3758j;
            if (stackedWidgetViewModel != null) {
                StringBuilder sbS = android.support.v4.media.e.s("id=", stackedWidgetViewModel.f7145r, " updateWidgetSize spanX=", i6, " spanY=");
                sbS.append(i10);
                LogTagBuildersKt.info(stackedWidgetViewModel, sbS.toString());
                g gVar2 = stackedWidgetViewModel.f7146s;
                if (gVar2 != null) {
                    gVar2.f4546b = i6;
                }
                if (gVar2 != null) {
                    gVar2.f4547c = i10;
                }
                ArrayList arrayList = stackedWidgetViewModel.w;
                ArrayList<cd.f> arrayList2 = new ArrayList(n.u0(arrayList, 10));
                Iterator it = arrayList.iterator();
                while (it.hasNext()) {
                    arrayList2.add(((e) it.next()).f4532a);
                }
                for (cd.f fVar : arrayList2) {
                    fVar.f4538j = i6;
                    fVar.f4539k = i10;
                    gVar.invoke(Integer.valueOf(fVar.f4536h), stackedWidgetViewModel.f7126e, Integer.valueOf(i6), Integer.valueOf(i10));
                }
                stackedWidgetViewModel.x();
            }
            StackedWidgetFastRecyclerView stackedWidgetFastRecyclerView = cVar.f3756h;
            FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = stackedWidgetFastRecyclerView.getAdapter();
            k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetAdapter");
            b bVar = (b) adapter;
            ResizeResult widgetResizeResult = bVar.f11028i.getWidgetResizeResult(i6, i10);
            Iterator it2 = bVar.f11032m.iterator();
            while (it2.hasNext()) {
                View view = ((e) it2.next()).f4533b;
                if (view instanceof HoneyAppWidgetHostView) {
                    HoneyAppWidgetHostView honeyAppWidgetHostView = (HoneyAppWidgetHostView) view;
                    honeyAppWidgetHostView.getLayoutParams().width = widgetResizeResult.getWidth();
                    honeyAppWidgetHostView.getLayoutParams().height = widgetResizeResult.getHeight();
                    honeyAppWidgetHostView.setResizeScaleResult(widgetResizeResult);
                    bVar.g(view);
                }
            }
            stackedWidgetFastRecyclerView.snapToPage(stackedWidgetFastRecyclerView.getCurrentPage(), 0);
        }
    }
}
