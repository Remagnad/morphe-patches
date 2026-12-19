package t9;

import android.view.View;
import androidx.lifecycle.ViewKt;
import f.o0;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class k implements View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ View f22925e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ d9.m f22926h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ l f22927i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ a f22928j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ CoroutineScope f22929k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ s9.b f22930l;

    public k(View view, d9.m mVar, l lVar, a aVar, CoroutineScope coroutineScope, s9.b bVar) {
        this.f22925e = view;
        this.f22926h = mVar;
        this.f22927i = lVar;
        this.f22928j = aVar;
        this.f22929k = coroutineScope;
        this.f22930l = bVar;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
        gi.k.m(view, "view");
        this.f22925e.removeOnAttachStateChangeListener(this);
        View view2 = this.f22927i.itemView;
        gi.k.l(view2, "itemView");
        this.f22926h.setLifecycleOwner(ViewKt.findViewTreeLifecycleOwner(view2));
        l lVar = this.f22927i;
        lVar.f22931h.f8515h.f8462e.setOnClickListener(new o0(this.f22928j, lVar, this.f22929k, this.f22930l, 2));
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        gi.k.m(view, "view");
    }
}
