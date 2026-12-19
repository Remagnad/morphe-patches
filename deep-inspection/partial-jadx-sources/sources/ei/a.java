package ei;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.Toolbar;
import androidx.databinding.ViewDataBinding;
import com.samsung.app.honeyspace.edge.appsedge.app.viewmodel.AppsEdgeSettingViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f9840l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f9841e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final FrameLayout f9842h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f9843i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Toolbar f9844j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public AppsEdgeSettingViewModel f9845k;

    public a(Object obj, View view, LinearLayout linearLayout, FrameLayout frameLayout, LinearLayout linearLayout2, Toolbar toolbar) {
        super(obj, view, 1);
        this.f9841e = linearLayout;
        this.f9842h = frameLayout;
        this.f9843i = linearLayout2;
        this.f9844j = toolbar;
    }

    public abstract void c(AppsEdgeSettingViewModel appsEdgeSettingViewModel);
}
