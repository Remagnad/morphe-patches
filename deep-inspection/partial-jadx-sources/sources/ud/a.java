package ud;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarButtonsLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.NavigationBarGesturesLayout;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarRoot;
import com.honeyspace.ui.honeypots.taskbar.presentation.TaskbarView;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f23784e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageView f23785h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ImageView f23786i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LinearLayout f23787j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final FrameLayout f23788k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final FrameLayout f23789l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final NavigationBarButtonsLayout f23790m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final NavigationBarGesturesLayout f23791n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final FrameLayout f23792o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final FrameLayout f23793p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final TaskbarView f23794q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final View f23795r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final View f23796s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final TaskbarRoot f23797t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final FrameLayout f23798u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public TaskbarViewModel f23799v;

    public a(Object obj, View view, LinearLayout linearLayout, ImageView imageView, ImageView imageView2, LinearLayout linearLayout2, FrameLayout frameLayout, FrameLayout frameLayout2, NavigationBarButtonsLayout navigationBarButtonsLayout, NavigationBarGesturesLayout navigationBarGesturesLayout, FrameLayout frameLayout3, FrameLayout frameLayout4, TaskbarView taskbarView, View view2, View view3, TaskbarRoot taskbarRoot, FrameLayout frameLayout5) {
        super(obj, view, 22);
        this.f23784e = linearLayout;
        this.f23785h = imageView;
        this.f23786i = imageView2;
        this.f23787j = linearLayout2;
        this.f23788k = frameLayout;
        this.f23789l = frameLayout2;
        this.f23790m = navigationBarButtonsLayout;
        this.f23791n = navigationBarGesturesLayout;
        this.f23792o = frameLayout3;
        this.f23793p = frameLayout4;
        this.f23794q = taskbarView;
        this.f23795r = view2;
        this.f23796s = view3;
        this.f23797t = taskbarRoot;
        this.f23798u = frameLayout5;
    }

    public abstract void c(TaskbarViewModel taskbarViewModel);
}
