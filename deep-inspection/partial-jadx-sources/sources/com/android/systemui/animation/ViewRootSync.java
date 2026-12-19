package com.android.systemui.animation;

import android.view.View;
import android.window.SurfaceSyncGroup;
import gi.k;
import kotlin.jvm.internal.j;
import mm.n;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class ViewRootSync {
    public static final ViewRootSync INSTANCE = new ViewRootSync();

    /* JADX INFO: renamed from: com.android.systemui.animation.ViewRootSync$synchronizeNextDraw$2, reason: invalid class name */
    public /* synthetic */ class AnonymousClass2 extends j implements a {
        public AnonymousClass2(Object obj) {
            super(0, obj, Runnable.class, "run", "run()V");
        }

        @Override // um.a
        /* JADX INFO: renamed from: invoke */
        public /* bridge */ /* synthetic */ Object mo181invoke() {
            m49invoke();
            return n.f17980a;
        }

        /* JADX INFO: renamed from: invoke, reason: collision with other method in class */
        public final void m49invoke() {
            ((Runnable) this.receiver).run();
        }
    }

    private ViewRootSync() {
    }

    public final void synchronizeNextDraw(View view, View view2, final a aVar) {
        k.m(view, "view");
        k.m(view2, "otherView");
        k.m(aVar, "then");
        if (!view.isAttachedToWindow() || view.getViewRootImpl() == null || !view2.isAttachedToWindow() || view2.getViewRootImpl() == null || k.d(view.getViewRootImpl(), view2.getViewRootImpl())) {
            aVar.mo181invoke();
            return;
        }
        SurfaceSyncGroup surfaceSyncGroup = new SurfaceSyncGroup("SysUIAnimation");
        surfaceSyncGroup.addSyncCompleteCallback(view.getContext().getMainExecutor(), new Runnable() { // from class: com.android.systemui.animation.ViewRootSync.synchronizeNextDraw.1
            @Override // java.lang.Runnable
            public final void run() {
                aVar.mo181invoke();
            }
        });
        surfaceSyncGroup.add(view.getRootSurfaceControl(), (Runnable) null);
        surfaceSyncGroup.add(view2.getRootSurfaceControl(), (Runnable) null);
        surfaceSyncGroup.markSyncReady();
    }

    public static final void synchronizeNextDraw(View view, View view2, Runnable runnable) {
        k.m(view, "view");
        k.m(view2, "otherView");
        k.m(runnable, "then");
        INSTANCE.synchronizeNextDraw(view, view2, new AnonymousClass2(runnable));
    }
}
