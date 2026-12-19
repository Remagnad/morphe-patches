package bd;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i extends ViewDataBinding {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f3776l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f3777e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageView f3778h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final FrameLayout f3779i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public StackedWidgetViewModel f3780j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Integer f3781k;

    public i(Object obj, View view, ImageView imageView, ImageView imageView2, FrameLayout frameLayout) {
        super(obj, view, 3);
        this.f3777e = imageView;
        this.f3778h = imageView2;
        this.f3779i = frameLayout;
    }

    public abstract void c(Integer num);

    public abstract void d(StackedWidgetViewModel stackedWidgetViewModel);
}
