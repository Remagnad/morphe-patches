package com.android.systemui.plugins.omni;

import a7.v;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.util.Log;
import android.view.View;
import androidx.picker.widget.t;
import androidx.preference.Preference;
import com.google.android.material.tabs.TabLayout;
import com.honeyspace.gesture.presentation.PagedOrientationHandler;
import com.honeyspace.gesture.presentation.TaskListContainer;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.HandleSettingFragment;
import com.samsung.lib.edge.frameworkreflector.RemoteViewsReflector;
import com.sec.android.app.launcher.R;
import el.d;
import java.io.Serializable;
import s2.i;
import t9.n;
import z6.g;
import z6.k;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b implements MainThreadInitializedObject.ObjectProvider, v, PagedOrientationHandler.Int2DAction, PagedOrientationHandler.Float2DAction, TaskListContainer.ComputePageScrollsLogic, k, t, i, RemoteViewsReflector.OnClickHandler {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f4867e;

    public /* synthetic */ b(int i6) {
        this.f4867e = i6;
    }

    @Override // androidx.picker.widget.t
    public final void a(int i6) {
    }

    @Override // z6.k
    public final void b(g gVar, int i6) {
        int i10 = n.f22936j;
        TabLayout tabLayout = gVar.f26225g;
        if (tabLayout == null) {
            throw new IllegalArgumentException("Tab not attached to a TabLayout");
        }
        gVar.f26220b = k9.c.E(tabLayout.getContext(), R.drawable.search_viewpager_dot_indicator);
        TabLayout tabLayout2 = gVar.f26225g;
        if (tabLayout2.A == 1 || tabLayout2.D == 2) {
            tabLayout2.y(true);
        }
        z6.i iVar = gVar.f26226h;
        if (iVar != null) {
            iVar.f();
        }
    }

    @Override // s2.i
    public final boolean c(Preference preference, Serializable serializable) {
        switch (this.f4867e) {
            case 10:
                int i6 = HandleSettingFragment.P;
                break;
            default:
                int i10 = HandleSettingFragment.P;
                break;
        }
        return true;
    }

    @Override // com.honeyspace.gesture.presentation.PagedOrientationHandler.Float2DAction
    public final void call(Object obj, float f10, float f11) {
        switch (this.f4867e) {
            case 5:
                ((Canvas) obj).translate(f10, f11);
                break;
            default:
                ((Matrix) obj).postTranslate(f10, f11);
                break;
        }
    }

    @Override // com.android.systemui.plugins.omni.MainThreadInitializedObject.ObjectProvider
    public final Object get(Context context) {
        return AssistStateManager.g(context);
    }

    @Override // com.samsung.lib.edge.frameworkreflector.RemoteViewsReflector.OnClickHandler
    public final boolean onClickHandler(View view, PendingIntent pendingIntent, Intent intent) {
        int i6 = d.f9885x;
        try {
            return !hi.a.c1(pendingIntent, view.getContext(), intent);
        } catch (IllegalArgumentException e3) {
            Log.e("Edge.PanelDescriptionView", e3.getMessage(), e3);
        }
    }

    @Override // com.honeyspace.gesture.presentation.TaskListContainer.ComputePageScrollsLogic
    public final boolean shouldIncludeView(View view) {
        return TaskListContainer.lambda$static$0(view);
    }

    @Override // com.honeyspace.gesture.presentation.PagedOrientationHandler.Int2DAction
    public final void call(Object obj, int i6, int i10) {
        switch (this.f4867e) {
            case 3:
                ((View) obj).scrollBy(i6, i10);
                break;
            default:
                ((View) obj).scrollTo(i6, i10);
                break;
        }
    }
}
