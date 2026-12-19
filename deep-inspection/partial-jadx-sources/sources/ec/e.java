package ec;

import android.view.View;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.hotseat.presentation.MoreTaskRecyclerView;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final LinearLayout f9675e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MoreTaskRecyclerView f9676h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public RunningTaskViewModel f9677i;

    public e(Object obj, View view, LinearLayout linearLayout, MoreTaskRecyclerView moreTaskRecyclerView) {
        super(obj, view, 0);
        this.f9675e = linearLayout;
        this.f9676h = moreTaskRecyclerView;
    }
}
