package com.honeyspace.ui.honeypots.widgetlist.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.r;
import com.sec.android.app.launcher.R;
import ef.a;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class ListRecyclerView extends RecyclerView {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f7404e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ListRecyclerView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        int i6 = a.f9713i;
        View root = ((a) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.add_btn_container, null, false, DataBindingUtil.getDefaultComponent())).getRoot();
        k.l(root, "inflate(\n        LayoutI…\n        false\n    ).root");
        this.f7404e = root;
    }

    @Override // androidx.recyclerview.widget.RecyclerView, android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        WindowInsetsController windowInsetsController = getRootView().getWindowInsetsController();
        WindowInsets rootWindowInsets = getRootView().getRootWindowInsets();
        boolean z2 = rootWindowInsets != null && rootWindowInsets.isVisible(WindowInsets.Type.ime());
        if (windowInsetsController != null && z2) {
            windowInsetsController.hide(WindowInsets.Type.ime());
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public final View getAddButtonContainer() {
        return this.f7404e;
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        getContext();
        setLayoutManager(new LinearLayoutManager(1, false));
        setItemAnimator(new r());
    }
}
