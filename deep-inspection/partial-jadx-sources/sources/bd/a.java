package bd;

import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f3750e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final k f3751h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public StackedWidgetViewModel f3752i;

    public a(Object obj, View view, FrameLayout frameLayout, k kVar) {
        super(obj, view, 2);
        this.f3750e = frameLayout;
        this.f3751h = kVar;
    }

    public abstract void c(StackedWidgetViewModel stackedWidgetViewModel);
}
