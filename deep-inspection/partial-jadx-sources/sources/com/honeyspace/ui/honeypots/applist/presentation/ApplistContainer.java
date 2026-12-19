package com.honeyspace.ui.honeypots.applist.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.ItemSearchable;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.PopupFolderMode;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import gi.k;
import ha.c;
import i4.e;
import ka.q;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class ApplistContainer extends FrameLayout implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6606e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ApplistViewModel f6607h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public NavigationModeSource f6608i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public FastRecyclerView.FastRecyclerViewAdapter f6609j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final j f6610k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f6611l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ApplistContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6606e = "ApplistContainer";
        this.f6610k = e.n(context, 10);
    }

    private final WindowBounds getWindowBounds() {
        return (WindowBounds) this.f6610k.getValue();
    }

    public final void a(int i6) {
        ApplistViewModel applistViewModel = this.f6607h;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        ha.e eVarA = applistViewModel.A(i6);
        LogTagBuildersKt.info(this, "resetLocateApp() id: " + i6 + ", item: " + eVarA);
        if (eVarA instanceof c) {
            FastRecyclerView.FastRecyclerViewAdapter fastRecyclerViewAdapter = this.f6609j;
            k.k(fastRecyclerViewAdapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.applist.presentation.AppListFastRecyclerViewAdapter");
            Honey honeyA = ((q) fastRecyclerViewAdapter).a(eVarA);
            if (honeyA != null && (honeyA instanceof ItemSearchable)) {
                ((ItemSearchable) honeyA).resetLocatedApp();
            }
            ApplistViewModel applistViewModel2 = this.f6607h;
            if (applistViewModel2 != null) {
                applistViewModel2.f6651f1 = -1;
            } else {
                k.Z("viewModel");
                throw null;
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        boolean z3 = false;
        if (motionEvent != null && motionEvent.getAction() == 0) {
            ApplistViewModel applistViewModel = this.f6607h;
            if (applistViewModel == null) {
                k.Z("viewModel");
                throw null;
            }
            int i6 = applistViewModel.f6651f1;
            if (i6 != -1) {
                if (applistViewModel == null) {
                    k.Z("viewModel");
                    throw null;
                }
                a(i6);
            }
        }
        ApplistViewModel applistViewModel2 = this.f6607h;
        if (applistViewModel2 == null) {
            k.Z("viewModel");
            throw null;
        }
        if (applistViewModel2.f6695v0 instanceof PopupFolderMode) {
            if (motionEvent != null && motionEvent.getAction() == 1) {
                HoneyScreenManager.DefaultImpls.gotoScreenWithAnimation$default(applistViewModel2.f6671n, AppScreen.Normal.INSTANCE, 0.0f, false, false, false, false, false, 0L, 0.0f, 510, null);
            }
            z2 = true;
        } else {
            z2 = false;
        }
        if (z2) {
            return true;
        }
        Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null;
        if (numValueOf != null && numValueOf.intValue() == 0) {
            this.f6611l = motionEvent.getX() < ((float) getWindowBounds().getGestureActionInsets().left) || motionEvent.getX() > ((float) (getWidth() - getWindowBounds().getGestureActionInsets().right));
        } else if (numValueOf != null && numValueOf.intValue() == 2 && this.f6611l) {
            z3 = true;
        }
        if (z3) {
            return true;
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // android.view.ViewGroup
    public int getDescendantFocusability() {
        ApplistViewModel applistViewModel = this.f6607h;
        if (applistViewModel == null) {
            k.Z("viewModel");
            throw null;
        }
        if (!(k.d(applistViewModel.f6695v0, AppScreen.Normal.INSTANCE) || k.d(applistViewModel.f6695v0, AppScreen.Select.INSTANCE))) {
            ApplistViewModel applistViewModel2 = this.f6607h;
            if (applistViewModel2 == null) {
                k.Z("viewModel");
                throw null;
            }
            if (!applistViewModel2.f6693u0) {
                return 393216;
            }
        }
        return super.getDescendantFocusability();
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6606e;
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " - visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }
}
