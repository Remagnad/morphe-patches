package d9;

import android.graphics.Insets;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.RelativeLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.control.GestureControlView;

/* JADX INFO: loaded from: classes.dex */
public abstract class z0 extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RelativeLayout f8615e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final GestureControlView f8616h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final FrameLayout f8617i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final RelativeLayout f8618j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Insets f8619k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public p9.d f8620l;

    public z0(Object obj, View view, RelativeLayout relativeLayout, GestureControlView gestureControlView, FrameLayout frameLayout, RelativeLayout relativeLayout2) {
        super(obj, view, 0);
        this.f8615e = relativeLayout;
        this.f8616h = gestureControlView;
        this.f8617i = frameLayout;
        this.f8618j = relativeLayout2;
    }

    public abstract void c(Insets insets);

    public abstract void d(p9.d dVar);
}
