package ec;

import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.NoScrollRecyclerView;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class m extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f9695e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final NoScrollRecyclerView f9696h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f9697i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public RunningTaskViewModel f9698j;

    public m(Object obj, View view, ImageView imageView, NoScrollRecyclerView noScrollRecyclerView, LinearLayout linearLayout) {
        super(obj, view, 1);
        this.f9695e = imageView;
        this.f9696h = noScrollRecyclerView;
        this.f9697i = linearLayout;
    }

    public abstract void c(RunningTaskViewModel runningTaskViewModel);
}
