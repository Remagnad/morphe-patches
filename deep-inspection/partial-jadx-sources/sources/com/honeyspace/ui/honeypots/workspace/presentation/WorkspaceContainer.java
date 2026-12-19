package com.honeyspace.ui.honeypots.workspace.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import cn.m;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.NaviMode;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.PopupFolderMode;
import com.honeyspace.ui.common.ScreenView;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import gi.k;
import ie.a1;
import jc.c0;
import k9.a;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class WorkspaceContainer extends FrameLayout implements ScreenView, View.OnDragListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WorkspaceViewModel f7521e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public NavigationModeSource f7522h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f7523i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final j f7524j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public WorkspaceContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7524j = k.G(new a1(context, 16));
    }

    private final WindowBounds getWindowBounds() {
        return (WindowBounds) this.f7524j.getValue();
    }

    /* JADX WARN: Code duplicated, block: B:32:0x005b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:33:0x005c  */
    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        WorkspaceViewModel workspaceViewModel = this.f7521e;
        if (workspaceViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        boolean z2 = false;
        if (!(workspaceViewModel.N() instanceof PopupFolderMode)) {
            if (workspaceViewModel.a0().isActiveTouchEvent()) {
                if (motionEvent != null) {
                    workspaceViewModel.a0().handleTouchEvent(motionEvent);
                }
                if (!workspaceViewModel.a0().isStartedPageReordering()) {
                    if (!(motionEvent != null && motionEvent.getActionMasked() == 5)) {
                        if (motionEvent != null && motionEvent.getActionMasked() == 6) {
                        }
                    }
                }
            }
            if (z2) {
                return true;
            }
            return super.dispatchTouchEvent(motionEvent);
        }
        if (motionEvent != null && motionEvent.getAction() == 1) {
            z2 = true;
        }
        if (z2) {
            workspaceViewModel.R1.mo181invoke();
        }
        z2 = true;
        if (z2) {
            return true;
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // android.view.ViewGroup
    public int getDescendantFocusability() {
        WorkspaceViewModel workspaceViewModel = this.f7521e;
        if (workspaceViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (k.d(workspaceViewModel.N(), HomeScreen.Normal.INSTANCE) || k.d(workspaceViewModel.N(), HomeScreen.Select.INSTANCE)) {
            return super.getDescendantFocusability();
        }
        return 393216;
    }

    @Override // com.honeyspace.ui.common.ScreenView
    public final boolean isHomeScreenView() {
        return ScreenView.DefaultImpls.isHomeScreenView(this);
    }

    @Override // com.honeyspace.ui.common.ScreenView
    public final boolean isHotSeatPotView() {
        return ScreenView.DefaultImpls.isHotSeatPotView(this);
    }

    @Override // com.honeyspace.ui.common.ScreenView
    public final boolean isWorkspacePotView() {
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        setOnDragListener(this);
    }

    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        WorkspaceFastRecyclerView workspaceFastRecyclerView;
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        boolean z2 = true;
        if (numValueOf == null || numValueOf.intValue() != 1) {
            if (!(((numValueOf != null && numValueOf.intValue() == 2) || (numValueOf != null && numValueOf.intValue() == 3)) || (numValueOf != null && numValueOf.intValue() == 5)) && (numValueOf == null || numValueOf.intValue() != 6)) {
                z2 = false;
            }
            if (!z2 || (workspaceFastRecyclerView = (WorkspaceFastRecyclerView) m.D0(m.z0(a.B(this), c0.K))) == null) {
                return false;
            }
            int[] iArr = new int[2];
            getLocationOnScreen(iArr);
            return workspaceFastRecyclerView.m(dragEvent, iArr);
        }
        WorkspaceViewModel workspaceViewModel = this.f7521e;
        if (workspaceViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (((Boolean) workspaceViewModel.O1.mo181invoke()).booleanValue()) {
            return false;
        }
        WorkspaceViewModel workspaceViewModel2 = this.f7521e;
        if (workspaceViewModel2 == null) {
            k.Z("viewModel");
            throw null;
        }
        if (((Boolean) workspaceViewModel2.P1.mo181invoke()).booleanValue()) {
            return false;
        }
        WorkspaceViewModel workspaceViewModel3 = this.f7521e;
        if (workspaceViewModel3 != null) {
            return workspaceViewModel3.O().isInterestingData(dragEvent, HoneyType.WORKSPACE);
        }
        k.Z("viewModel");
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x002a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:14:0x002c  */
    /* JADX WARN: Code duplicated, block: B:23:0x0068  */
    /* JADX WARN: Code duplicated, block: B:25:0x007b  */
    /* JADX WARN: Code duplicated, block: B:26:0x007d  */
    /* JADX WARN: Code duplicated, block: B:28:0x0081  */
    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        Integer numValueOf;
        WindowBounds windowBounds;
        Context context;
        boolean z2;
        WorkspaceViewModel workspaceViewModel = this.f7521e;
        if (workspaceViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        boolean z3 = false;
        if (k.d(workspaceViewModel.N(), HomeScreen.Normal.INSTANCE)) {
            NavigationModeSource navigationModeSource = this.f7522h;
            if (navigationModeSource == null) {
                k.Z("navigationModeSource");
                throw null;
            }
            if (navigationModeSource.getMode().getValue() == NaviMode.S_GESTURE) {
                if (motionEvent != null) {
                }
                if (numValueOf != null) {
                    if (motionEvent.getX() >= getWindowBounds().getGestureActionInsets().left) {
                        windowBounds = getWindowBounds();
                        context = getContext();
                        k.l(context, "context");
                        if (windowBounds.supportTouchDownInGestureActionArea(context)) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                    } else {
                        windowBounds = getWindowBounds();
                        context = getContext();
                        k.l(context, "context");
                        if (windowBounds.supportTouchDownInGestureActionArea(context)) {
                            z2 = true;
                        } else {
                            z2 = false;
                        }
                    }
                    this.f7523i = z2;
                } else if (numValueOf != null) {
                    z3 = true;
                }
            }
        } else {
            numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null;
            if (numValueOf != null && numValueOf.intValue() == 0) {
                if (motionEvent.getX() >= getWindowBounds().getGestureActionInsets().left || motionEvent.getX() > getWidth() - getWindowBounds().getGestureActionInsets().right) {
                    windowBounds = getWindowBounds();
                    context = getContext();
                    k.l(context, "context");
                    if (windowBounds.supportTouchDownInGestureActionArea(context)) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } else {
                    z2 = false;
                }
                this.f7523i = z2;
            } else if (numValueOf != null && numValueOf.intValue() == 2 && this.f7523i) {
                z3 = true;
            }
        }
        if (z3) {
            return true;
        }
        return super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " - visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }
}
