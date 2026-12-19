package com.honeyspace.ui.honeypots.widgetlist.presentation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.sec.android.app.launcher.R;
import ef.a;
import ef.g;
import gi.k;
import ie.a1;
import mm.j;

/* JADX INFO: loaded from: classes2.dex */
public final class AddWidgetView extends FrameLayout {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ViewGroup f7383e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public g f7384h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final j f7385i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AddWidgetView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        LayoutInflater layoutInflaterFrom = LayoutInflater.from(context);
        int i6 = a.f9713i;
        View root = ((a) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.add_btn_container, null, false, DataBindingUtil.getDefaultComponent())).getRoot();
        k.k(root, "null cannot be cast to non-null type android.view.ViewGroup");
        this.f7383e = (ViewGroup) root;
        this.f7385i = k.G(new a1(context, 4));
    }

    private final SALogging getSaLogging() {
        return (SALogging) this.f7385i.getValue();
    }

    @Override // android.view.View
    public final boolean onGenericMotionEvent(MotionEvent motionEvent) {
        Integer numValueOf = motionEvent != null ? Integer.valueOf(motionEvent.getAction()) : null;
        if (numValueOf != null && numValueOf.intValue() == 8) {
            return true;
        }
        return super.onGenericMotionEvent(motionEvent);
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z2 = false;
        if (motionEvent != null && motionEvent.getAction() == 1) {
            z2 = true;
        }
        if (z2) {
            g gVar = this.f7384h;
            if (gVar != null) {
                if (gVar == null) {
                    k.Z("binding");
                    throw null;
                }
                WidgetListViewModel widgetListViewModel = gVar.f9752m;
                if (widgetListViewModel != null) {
                    widgetListViewModel.c();
                }
            }
            SALogging saLogging = getSaLogging();
            Context context = getContext();
            k.l(context, "context");
            SALogging.insertEventLog$default(saLogging, context, SALogging.Constants.Screen.WIDGET_FOLDER, SALogging.Constants.Event.WIDGET_CLOSE_SCREEN, 0L, "2", null, 40, null);
        }
        return true;
    }
}
