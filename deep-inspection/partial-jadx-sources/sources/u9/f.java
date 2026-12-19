package u9;

import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import androidx.lifecycle.ViewKt;

/* JADX INFO: loaded from: classes.dex */
public final class f implements View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ View f23740e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ViewDataBinding f23741h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ h f23742i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Drawable f23743j;

    public f(View view, ViewDataBinding viewDataBinding, h hVar, Drawable drawable) {
        this.f23740e = view;
        this.f23741h = viewDataBinding;
        this.f23742i = hVar;
        this.f23743j = drawable;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
        gi.k.m(view, "view");
        this.f23740e.removeOnAttachStateChangeListener(this);
        h hVar = this.f23742i;
        View view2 = hVar.itemView;
        gi.k.l(view2, "itemView");
        this.f23741h.setLifecycleOwner(ViewKt.findViewTreeLifecycleOwner(view2));
        ImageView imageViewR = hVar.r();
        if (imageViewR != null) {
            imageViewR.setImageDrawable(this.f23743j);
        }
        hVar.getClass();
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        gi.k.m(view, "view");
    }
}
