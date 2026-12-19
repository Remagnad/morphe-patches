package oa;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class q extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f18830e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageButton f18831h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ra.b f18832i;

    public q(Object obj, View view, FrameLayout frameLayout, ImageButton imageButton) {
        super(obj, view, 0);
        this.f18830e = frameLayout;
        this.f18831h = imageButton;
    }

    public abstract void c(ra.b bVar);
}
