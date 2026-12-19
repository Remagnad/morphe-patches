package d9;

import android.graphics.Insets;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.control.GestureControlView;

/* JADX INFO: loaded from: classes.dex */
public abstract class x0 extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final GestureControlView f8603e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f8604h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final FrameLayout f8605i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Insets f8606j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Integer f8607k;

    public x0(Object obj, View view, GestureControlView gestureControlView, LinearLayout linearLayout, FrameLayout frameLayout) {
        super(obj, view, 0);
        this.f8603e = gestureControlView;
        this.f8604h = linearLayout;
        this.f8605i = frameLayout;
    }

    public abstract void c(Insets insets);

    public abstract void d(Integer num);
}
