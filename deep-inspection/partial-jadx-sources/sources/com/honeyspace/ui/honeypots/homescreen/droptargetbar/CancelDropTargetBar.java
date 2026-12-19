package com.honeyspace.ui.honeypots.homescreen.droptargetbar;

import android.content.Context;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.widget.FrameLayout;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.widget.a;
import com.sec.android.app.launcher.R;
import gi.k;
import i4.e;
import mm.j;
import tb.b;

/* JADX INFO: loaded from: classes2.dex */
public class CancelDropTargetBar extends FrameLayout implements View.OnDragListener {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final /* synthetic */ int f6880m = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f6881e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f6882h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CancelDropTarget f6883i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f6884j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ViewPropertyAnimator f6885k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final a f6886l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CancelDropTargetBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        k.m(context, "context");
        this.f6881e = e.n(context, 20);
        this.f6882h = e.n(context, 19);
        setOnDragListener(this);
        this.f6886l = new a(5, this);
    }

    private final DeviceStatusSource getDeviceStatusSource() {
        return (DeviceStatusSource) this.f6882h.getValue();
    }

    private final int getVisibleButtons() {
        CancelDropTarget cancelDropTarget = this.f6883i;
        if (cancelDropTarget != null) {
            return cancelDropTarget.getVisibility() != 8 ? 1 : 0;
        }
        k.Z("dropTarget");
        throw null;
    }

    private final WindowBounds getWindowBounds() {
        return (WindowBounds) this.f6881e.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void setDropTargetVisibility(boolean z2) {
        CancelDropTarget cancelDropTarget = this.f6883i;
        if (cancelDropTarget == null) {
            k.Z("dropTarget");
            throw null;
        }
        if (cancelDropTarget.getCancelVisible() != z2) {
            CancelDropTarget cancelDropTarget2 = this.f6883i;
            if (cancelDropTarget2 == null) {
                k.Z("dropTarget");
                throw null;
            }
            cancelDropTarget2.setCancelVisible(z2);
            CancelDropTarget cancelDropTarget3 = this.f6883i;
            if (cancelDropTarget3 != null) {
                cancelDropTarget3.setVisibility(z2 ? 0 : 8);
            } else {
                k.Z("dropTarget");
                throw null;
            }
        }
    }

    public final void b() {
        CancelDropTarget cancelDropTarget = this.f6883i;
        if (cancelDropTarget == null) {
            k.Z("dropTarget");
            throw null;
        }
        if (cancelDropTarget.getVisibility() != 8) {
            this.f6884j = true;
            setAlpha(0.0f);
            setVisibility(0);
        }
        setDropTargetVisibility(true);
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        layoutParams2.width = getWindowBounds().getWidth();
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel() || (companion.isFoldModel() && DeviceStatusSource.DefaultImpls.isMainState$default(getDeviceStatusSource(), false, 1, null))) {
            layoutParams2.height = ((int) getResources().getDimension(R.dimen.drop_target_cancel_bar_height_fold_tablet)) + (companion.isTabletModel() ? getWindowBounds().getCutout().top : 0);
            setPadding(getWindowBounds().getInsetsIgnoreCutout().left, ((int) getResources().getDimension(R.dimen.drop_target_cancel_circle_top_padding_width_fold_tablet)) + (companion.isTabletModel() ? getWindowBounds().getCutout().top : 0), getWindowBounds().getInsetsIgnoreCutout().right, 0);
        } else if (getWindowBounds().isLandscape()) {
            layoutParams2.height = (int) getResources().getFraction(R.fraction.drop_target_cancel_size_height, getWindowBounds().getBaseScreenSize().y, 1);
            setPadding(getWindowBounds().getInsetsIgnoreCutout().left, 0, getWindowBounds().getInsetsIgnoreCutout().right, 0);
        } else {
            layoutParams2.height = (int) getResources().getFraction(R.fraction.drop_target_bar_cancel_size_height, getWindowBounds().getBaseScreenSize().y, 1);
            setPadding(getWindowBounds().getInsetsIgnoreCutout().left, 0, getWindowBounds().getInsetsIgnoreCutout().right, 0);
        }
        layoutParams2.gravity = 49;
        setLayoutParams(layoutParams2);
        if (getVisibleButtons() == 1) {
            CancelDropTarget cancelDropTarget2 = this.f6883i;
            if (cancelDropTarget2 == null) {
                k.Z("dropTarget");
                throw null;
            }
            cancelDropTarget2.h();
            CancelDropTarget cancelDropTarget3 = this.f6883i;
            if (cancelDropTarget3 == null) {
                k.Z("dropTarget");
                throw null;
            }
            cancelDropTarget3.g(layoutParams2.height);
        }
        CancelDropTarget cancelDropTarget4 = this.f6883i;
        if (cancelDropTarget4 == null) {
            k.Z("dropTarget");
            throw null;
        }
        if (cancelDropTarget4.getVisibility() != 8) {
            CancelDropTarget cancelDropTarget5 = this.f6883i;
            if (cancelDropTarget5 == null) {
                k.Z("dropTarget");
                throw null;
            }
            if (cancelDropTarget5.getCancelVisible()) {
                setAlpha(1.0f);
                CancelDropTarget cancelDropTarget6 = this.f6883i;
                if (cancelDropTarget6 != null) {
                    cancelDropTarget6.c();
                } else {
                    k.Z("dropTarget");
                    throw null;
                }
            }
        }
    }

    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        um.a aVar;
        k.m(view, "view");
        k.m(dragEvent, "dragEvent");
        switch (dragEvent.getAction()) {
            case 1:
                CancelDropTarget cancelDropTarget = this.f6883i;
                if (cancelDropTarget == null) {
                    k.Z("dropTarget");
                    throw null;
                }
                cancelDropTarget.setVisibility(cancelDropTarget.f6871h ? 0 : 8);
                break;
                break;
            case 2:
                break;
            case 3:
                CancelDropTarget cancelDropTarget2 = this.f6883i;
                if (cancelDropTarget2 == null) {
                    k.Z("dropTarget");
                    throw null;
                }
                cancelDropTarget2.f(dragEvent);
                break;
                break;
            case 4:
                CancelDropTarget cancelDropTarget3 = this.f6883i;
                if (cancelDropTarget3 == null) {
                    k.Z("dropTarget");
                    throw null;
                }
                cancelDropTarget3.f6870e = false;
                cancelDropTarget3.f6871h = false;
                if (!cancelDropTarget3.f6874k && (aVar = cancelDropTarget3.f6879p) != null) {
                    aVar.mo181invoke();
                }
                break;
                break;
            case 5:
                CancelDropTarget cancelDropTarget4 = this.f6883i;
                if (cancelDropTarget4 == null) {
                    k.Z("dropTarget");
                    throw null;
                }
                if (cancelDropTarget4.f6873j == null) {
                    Context context = cancelDropTarget4.getContext();
                    k.l(context, "context");
                    b bVar = new b(context, cancelDropTarget4.getWidth(), cancelDropTarget4.getCompoundDrawablePadding());
                    cancelDropTarget4.f6873j = bVar;
                    CancelDropTargetBar cancelDropTargetBar = cancelDropTarget4.f6872i;
                    if (cancelDropTargetBar != null) {
                        cancelDropTargetBar.addView(bVar);
                    }
                }
                if (cancelDropTarget4.f6871h) {
                    cancelDropTarget4.f6870e = true;
                    b bVar2 = cancelDropTarget4.f6873j;
                    if (bVar2 != null) {
                        bVar2.setVisibility(0);
                    }
                    cancelDropTarget4.b(true);
                    cancelDropTarget4.d(true);
                } else {
                    b bVar3 = cancelDropTarget4.f6873j;
                    if (bVar3 != null) {
                        bVar3.setVisibility(4);
                    }
                }
                cancelDropTarget4.sendAccessibilityEvent(4);
                break;
                break;
            case 6:
                CancelDropTarget cancelDropTarget5 = this.f6883i;
                if (cancelDropTarget5 == null) {
                    k.Z("dropTarget");
                    throw null;
                }
                if (cancelDropTarget5.f6870e) {
                    cancelDropTarget5.b(false);
                    cancelDropTarget5.d(false);
                    cancelDropTarget5.f6870e = false;
                }
                break;
                break;
            default:
                return false;
        }
        return true;
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        WindowBounds windowBounds = getWindowBounds();
        Context context = getContext();
        k.l(context, "context");
        windowBounds.update(context);
        View childAt = getChildAt(0);
        k.k(childAt, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.homescreen.droptargetbar.CancelDropTarget");
        CancelDropTarget cancelDropTarget = (CancelDropTarget) childAt;
        this.f6883i = cancelDropTarget;
        cancelDropTarget.setDropTargetBar(this);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        getVisibleButtons();
    }
}
