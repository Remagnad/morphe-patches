package da;

import android.view.View;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f8628e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final RelativeLayout f8629h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f8630i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final CoordinatorLayout f8631j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Toolbar f8632k;

    public c(Object obj, View view, LinearLayout linearLayout, RelativeLayout relativeLayout, LinearLayout linearLayout2, CoordinatorLayout coordinatorLayout, Toolbar toolbar) {
        super(obj, view, 0);
        this.f8628e = linearLayout;
        this.f8629h = relativeLayout;
        this.f8630i = linearLayout2;
        this.f8631j = coordinatorLayout;
        this.f8632k = toolbar;
    }
}
