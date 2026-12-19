package com.honeyspace.ui.honeypots.applist.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.View;
import android.widget.LinearLayout;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.sec.android.app.launcher.plugins.monetize.Monetize;
import gi.k;
import ja.d;

/* JADX INFO: loaded from: classes2.dex */
public final class AppsMonetizeContainer extends LinearLayout implements View.OnUnhandledKeyEventListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ApplistViewModel f6624e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public d f6625h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f6626i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AppsMonetizeContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        addOnUnhandledKeyEventListener(this);
    }

    @Override // android.view.View.OnUnhandledKeyEventListener
    public final boolean onUnhandledKeyEvent(View view, KeyEvent keyEvent) {
        ApplistViewModel applistViewModel = this.f6624e;
        if (k.d(applistViewModel != null ? applistViewModel.f6695v0 : null, AppScreen.Normal.INSTANCE) && this.f6626i) {
            if ((keyEvent != null && keyEvent.getAction() == 0) && keyEvent.getKeyCode() == 4) {
                d dVar = this.f6625h;
                if (dVar == null) {
                    k.Z("monetizePluginListener");
                    throw null;
                }
                Monetize monetize = dVar.f15162j;
                if (monetize != null) {
                    return monetize.onBackPressed();
                }
                return false;
            }
        }
        return dispatchKeyEvent(keyEvent);
    }

    public final void setMonetizeSelected(boolean z2) {
        this.f6626i = z2;
    }
}
