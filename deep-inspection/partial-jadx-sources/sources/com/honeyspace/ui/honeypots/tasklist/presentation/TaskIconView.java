package com.honeyspace.ui.honeypots.tasklist.presentation;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.sec.android.app.launcher.R;
import de.o;
import de.q;
import ee.b;
import gi.k;
import hc.c;
import java.lang.reflect.Method;
import java.util.ArrayList;
import mm.j;
import pe.a;
import pe.d;
import pe.e;
import pe.f;
import pe.g;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskIconView extends View {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Drawable f7278e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f7279h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskIconView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        k.m(context, "context");
        this.f7279h = k.G(new c(23, this));
    }

    private final f getTaskMenu() {
        return (f) this.f7279h.getValue();
    }

    public final void a() {
        if (getTaskMenu().isShowing()) {
            getTaskMenu().dismiss();
        }
    }

    public final void b(b bVar, TaskListViewModel taskListViewModel, boolean z2, se.f fVar, boolean z3) {
        k.m(bVar, "itemData");
        k.m(taskListViewModel, "taskListViewModel");
        getTaskMenu().f19987i.f8812e.removeAllViews();
        ArrayList arrayList = new ArrayList();
        Task task = (Task) bVar.f9705a.get(0);
        Context context = getContext();
        k.l(context, "context");
        arrayList.add(new a(context, task));
        Context context2 = getContext();
        k.l(context2, "context");
        arrayList.add(new pe.c(context2, task, taskListViewModel));
        Context context3 = getContext();
        k.l(context3, "context");
        arrayList.add(new pe.b(context3, task, taskListViewModel, z2));
        Context context4 = getContext();
        k.l(context4, "context");
        arrayList.add(new e(context4, task, taskListViewModel, bVar));
        Context context5 = getContext();
        k.l(context5, "context");
        arrayList.add(new d(context5, task, taskListViewModel, fVar));
        ArrayList<g> arrayList2 = new ArrayList();
        for (Object obj : arrayList) {
            if (((g) obj).d()) {
                arrayList2.add(obj);
            }
        }
        f taskMenu = getTaskMenu();
        for (g gVar : arrayList2) {
            taskMenu.getClass();
            k.m(gVar, "taskMenuItem");
            LayoutInflater layoutInflaterFrom = LayoutInflater.from(taskMenu.f19985e);
            int i6 = o.f8806i;
            o oVar = (o) ViewDataBinding.inflateInternal(layoutInflaterFrom, R.layout.task_menu_item_layout, null, false, DataBindingUtil.getDefaultComponent());
            k.l(oVar, "inflate(LayoutInflater.from(context))");
            oVar.c(gVar);
            oVar.f8807e.setText(gVar.c());
            taskMenu.f19987i.f8812e.addView(oVar.getRoot());
            oVar.getRoot().setOnClickListener(new v1.d(17, taskMenu, gVar));
        }
        f taskMenu2 = getTaskMenu();
        boolean z9 = k.d(taskListViewModel.f7334o0.getValue(), Boolean.FALSE) && z3;
        taskMenu2.getClass();
        q qVar = taskMenu2.f19987i;
        View childAt = qVar.f8812e.getChildAt(0);
        childAt.setPadding(childAt.getPaddingLeft(), childAt.getContext().getResources().getDimensionPixelSize(R.dimen.task_menu_padding_top) + childAt.getPaddingTop(), childAt.getPaddingRight(), childAt.getPaddingBottom());
        LinearLayout linearLayout = qVar.f8812e;
        View childAt2 = linearLayout.getChildAt(linearLayout.getChildCount() - 1);
        childAt2.setPadding(childAt2.getPaddingLeft(), childAt2.getPaddingTop(), childAt2.getPaddingRight(), childAt2.getContext().getResources().getDimensionPixelSize(R.dimen.task_menu_padding_bottom) + childAt2.getPaddingBottom());
        Context context6 = taskMenu2.f19985e;
        boolean z10 = android.support.v4.media.e.i(context6) == 1;
        taskMenu2.getContentView().measure(0, 0);
        int dimensionPixelSize = context6.getResources().getDimensionPixelSize(R.dimen.task_menu_padding_end);
        taskMenu2.showAsDropDown(this, -(z9 ? z10 ? ((getMeasuredWidth() + taskMenu2.getContentView().getMeasuredWidth()) + dimensionPixelSize) / 2 : ((taskMenu2.getContentView().getMeasuredWidth() - getMeasuredWidth()) - dimensionPixelSize) / 2 : z10 ? taskMenu2.getContentView().getMeasuredWidth() - (getMeasuredWidth() / 2) : getMeasuredWidth() / 2), -(context6.getResources().getDimensionPixelSize(R.dimen.task_menu_elevation) + context6.getResources().getDimensionPixelSize(R.dimen.sesl_menu_popup_top_padding) + context6.getResources().getDimensionPixelSize(R.dimen.sesl_menu_popup_top_margin) + getMeasuredHeight()));
        tf.d dVar = new tf.d(context6);
        tf.a aVar = new tf.a();
        aVar.f23049a = "Open app options";
        tf.d.a(dVar, aVar);
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        k.m(canvas, "canvas");
        Drawable drawable = this.f7278e;
        if (drawable != null) {
            drawable.draw(canvas);
        }
    }

    @Override // android.view.View
    public void setAlpha(float f10) {
        super.setAlpha(f10);
        setVisibility(f10 > 0.0f ? 0 : 4);
    }

    public final void setIconData(Drawable drawable) {
        k.m(drawable, ParserConstants.ATTR_ICON);
        drawable.setBounds(new Rect(0, 0, getWidth(), getHeight()));
        this.f7278e = drawable;
        invalidate();
    }

    public final void setScrollableWhenShowTaskMenu(boolean z2) {
        f taskMenu = getTaskMenu();
        taskMenu.getClass();
        try {
            Method declaredMethod = PopupWindow.class.getDeclaredMethod("setAllowScrollingAnchorParent", Boolean.TYPE);
            declaredMethod.setAccessible(true);
            declaredMethod.invoke(taskMenu, Boolean.valueOf(z2));
        } catch (Exception e3) {
            LogTagBuildersKt.info(taskMenu, "setAllowScrollingAnchorParent: " + e3);
        }
    }
}
