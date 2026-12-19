package da;

import android.view.View;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f8621e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final RelativeLayout f8622h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f8623i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CoordinatorLayout f8624j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Toolbar f8625k;

    public a(Object obj, View view, LinearLayout linearLayout, RelativeLayout relativeLayout, LinearLayout linearLayout2, CoordinatorLayout coordinatorLayout, Toolbar toolbar) {
        super(obj, view, 0);
        this.f8621e = linearLayout;
        this.f8622h = relativeLayout;
        this.f8623i = linearLayout2;
        this.f8624j = coordinatorLayout;
        this.f8625k = toolbar;
    }
}
