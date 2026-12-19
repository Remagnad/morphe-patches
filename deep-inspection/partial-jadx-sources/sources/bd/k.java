package bd;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.Switch;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f3784e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Switch f3785h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AppCompatTextView f3786i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public StackedWidgetViewModel f3787j;

    public k(Object obj, View view, FrameLayout frameLayout, Switch r10, AppCompatTextView appCompatTextView) {
        super(obj, view, 4);
        this.f3784e = frameLayout;
        this.f3785h = r10;
        this.f3786i = appCompatTextView;
    }

    public abstract void c(StackedWidgetViewModel stackedWidgetViewModel);
}
