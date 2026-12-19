package ne;

import android.graphics.Bitmap;
import android.view.View;
import androidx.dynamicanimation.animation.k;
import androidx.recyclerview.widget.RecyclerView;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import of.p0;
import of.w;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class d implements androidx.dynamicanimation.animation.h {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f18183e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f18184h;

    public /* synthetic */ d(int i6, Object obj) {
        this.f18183e = i6;
        this.f18184h = obj;
    }

    @Override // androidx.dynamicanimation.animation.h
    public final void onAnimationEnd(k kVar, boolean z2, float f10, float f11) {
        int i6 = this.f18183e;
        Object obj = this.f18184h;
        switch (i6) {
            case 0:
                f fVar = (f) obj;
                Runnable runnable = fVar.f18210y;
                if (runnable != null) {
                    runnable.run();
                    fVar.f18210y = null;
                }
                fVar.f18208v = null;
                if (z2) {
                    return;
                }
                fVar.c();
                fVar.f18200n = 0;
                return;
            case 1:
                qe.k kVar2 = (qe.k) obj;
                gi.k.m(kVar2, "this$0");
                RecyclerView recyclerView = kVar2.f20890e;
                if (z2) {
                    View view = kVar2.f20906x;
                    if (view == null) {
                        gi.k.Z("targetView");
                        throw null;
                    }
                    view.setAlpha(1.0f);
                    View view2 = kVar2.f20906x;
                    if (view2 == null) {
                        gi.k.Z("targetView");
                        throw null;
                    }
                    uh.a.b0(view2, kVar2.a(), 0.0f);
                    if (kVar2.c().c()) {
                        View view3 = kVar2.f20906x;
                        if (view3 == null) {
                            gi.k.Z("targetView");
                            throw null;
                        }
                        kVar2.e(recyclerView, view3, 0.0f);
                    }
                } else {
                    recyclerView.fling(0, 0);
                }
                if (kVar2.c().c()) {
                    recyclerView.scrollToPosition(kVar2.f20903t);
                }
                kVar2.f();
                return;
            default:
                w wVar = (w) obj;
                gi.k.m(wVar, "this$0");
                LogTagBuildersKt.info(wVar, "Drop animation is ended");
                Bitmap bitmap = wVar.f19320h;
                if (!bitmap.isRecycled()) {
                    bitmap.recycle();
                }
                p0 p0Var = wVar.f19324l;
                if (p0Var != null) {
                    View view4 = p0Var.f19216a;
                    ((HoneyAppWidgetHostView) view4).setVisibility(0);
                    WorkspaceCellLayout workspaceCellLayout = p0Var.f19217b;
                    workspaceCellLayout.E = null;
                    WorkspaceCellLayout.i(view4, workspaceCellLayout);
                    return;
                }
                return;
        }
    }
}
