package t9;

import android.view.View;
import androidx.lifecycle.ViewKt;
import f.o0;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class f implements View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ View f22909e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ d9.m f22910h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g f22911i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ a f22912j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ CoroutineScope f22913k;

    public f(View view, d9.m mVar, g gVar, a aVar, CoroutineScope coroutineScope) {
        this.f22909e = view;
        this.f22910h = mVar;
        this.f22911i = gVar;
        this.f22912j = aVar;
        this.f22913k = coroutineScope;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
        gi.k.m(view, "view");
        this.f22909e.removeOnAttachStateChangeListener(this);
        View view2 = this.f22911i.itemView;
        gi.k.l(view2, "itemView");
        this.f22910h.setLifecycleOwner(ViewKt.findViewTreeLifecycleOwner(view2));
        g gVar = this.f22911i;
        gVar.f22914h.f8516i.f8481e.setOnClickListener(new o0(this.f22910h, gVar, this.f22912j, this.f22913k, 1));
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        gi.k.m(view, "view");
    }
}
