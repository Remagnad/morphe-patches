package yd;

import android.content.Context;
import android.view.Display;
import android.view.View;
import android.widget.FrameLayout;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.tips.TaskbarStashTips;
import com.honeyspace.ui.common.util.MultiValueAlpha;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarButtonsLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarView;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import dagger.hilt.EntryPoints;
import gi.k;
import gl.q;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f26091e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ud.a f26092h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final TaskbarViewModel f26093i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final MultiValueAlpha f26094j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HoneyGeneratedComponentManager f26095k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final d f26096l;

    public c(View view, ud.a aVar, TaskbarViewModel taskbarViewModel) {
        k.m(aVar, "binding");
        k.m(taskbarViewModel, "taskbarViewModel");
        this.f26091e = view;
        this.f26092h = aVar;
        this.f26093i = taskbarViewModel;
        FrameLayout frameLayout = aVar.f23788k;
        k.l(frameLayout, "binding.leftContextualButton");
        new MultiValueAlpha(frameLayout, 5);
        TaskbarView taskbarView = aVar.f23794q;
        k.l(taskbarView, "binding.taskBar");
        new MultiValueAlpha(taskbarView, 5);
        NavigationBarButtonsLayout navigationBarButtonsLayout = aVar.f23790m;
        k.l(navigationBarButtonsLayout, "binding.navbarButtonContainer");
        new MultiValueAlpha(navigationBarButtonsLayout, 5);
        NavigationBarGesturesLayout navigationBarGesturesLayout = aVar.f23791n;
        k.l(navigationBarGesturesLayout, "binding.navbarGestureContainer");
        this.f26094j = new MultiValueAlpha(navigationBarGesturesLayout, 5);
        FrameLayout frameLayout2 = aVar.f23792o;
        k.l(frameLayout2, "binding.rightContextualButton");
        new MultiValueAlpha(frameLayout2, 5);
        Context context = view.getContext();
        k.l(context, "root.context");
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeySpaceComponent = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
        this.f26095k = honeySpaceComponent;
        Display display = view.getContext().getDisplay();
        Object obj = EntryPoints.get(honeySpaceComponent.generatedComponent(display != null ? display.getDisplayId() : 0), d.class);
        k.l(obj, "get(\n        generatedCo…ryPoint::class.java\n    )");
        this.f26096l = (d) obj;
    }

    public final TaskbarStashTips a() {
        return (TaskbarStashTips) ((q) this.f26096l).F1.get();
    }

    public abstract void b();
}
