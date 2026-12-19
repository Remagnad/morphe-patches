package ok;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.RecyclerView;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f19483k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f19484e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final FrameLayout f19485h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final RecyclerView f19486i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public FromRecentViewModel f19487j;

    public c(Object obj, View view, LinearLayout linearLayout, FrameLayout frameLayout, RecyclerView recyclerView) {
        super(obj, view, 1);
        this.f19484e = linearLayout;
        this.f19485h = frameLayout;
        this.f19486i = recyclerView;
    }

    public abstract void c(FromRecentViewModel fromRecentViewModel);
}
