package com.honeyspace.ui.honeypots.widgetlist.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.sec.android.app.launcher.R;
import ef.a;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class ExpandedWidgetViewTablet extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ViewGroup f7386e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ExpandedWidgetViewTablet(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        int i6 = a.f9713i;
        View root = ((a) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.add_btn_container, null, false, DataBindingUtil.getDefaultComponent())).getRoot();
        k.k(root, "null cannot be cast to non-null type android.view.ViewGroup");
        this.f7386e = (ViewGroup) root;
    }
}
