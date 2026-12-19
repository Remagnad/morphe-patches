package d9;

import android.view.View;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f8390e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoordinatorLayout f8391h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Toolbar f8392i;

    public a(Object obj, View view, View view2, CoordinatorLayout coordinatorLayout, Toolbar toolbar) {
        super(obj, view, 0);
        this.f8390e = view2;
        this.f8391h = coordinatorLayout;
        this.f8392i = toolbar;
    }
}
