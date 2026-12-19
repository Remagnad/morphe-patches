package ok;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentSearchView;
import com.samsung.app.honeyspace.edge.fromrecent.presentation.FromRecentTextView;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f19468e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageView f19469h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f19470i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final FrameLayout f19471j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ImageView f19472k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final FrameLayout f19473l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final FromRecentSearchView f19474m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final FromRecentTextView f19475n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public FromRecentViewModel f19476o;

    public a(Object obj, View view, FrameLayout frameLayout, ImageView imageView, LinearLayout linearLayout, FrameLayout frameLayout2, ImageView imageView2, FrameLayout frameLayout3, FromRecentSearchView fromRecentSearchView, FromRecentTextView fromRecentTextView) {
        super(obj, view, 8);
        this.f19468e = frameLayout;
        this.f19469h = imageView;
        this.f19470i = linearLayout;
        this.f19471j = frameLayout2;
        this.f19472k = imageView2;
        this.f19473l = frameLayout3;
        this.f19474m = fromRecentSearchView;
        this.f19475n = fromRecentTextView;
    }

    public abstract void c(FromRecentViewModel fromRecentViewModel);
}
