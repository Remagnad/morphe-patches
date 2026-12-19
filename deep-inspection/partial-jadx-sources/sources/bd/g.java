package bd;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g extends ViewDataBinding {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f3770j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f3771e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageView f3772h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public StackedWidgetViewModel f3773i;

    public g(Object obj, View view, FrameLayout frameLayout, ImageView imageView) {
        super(obj, view, 0);
        this.f3771e = frameLayout;
        this.f3772h = imageView;
    }

    public abstract void c(StackedWidgetViewModel stackedWidgetViewModel);
}
