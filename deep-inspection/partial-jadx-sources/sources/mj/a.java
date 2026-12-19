package mj;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.RecyclerView;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final RelativeLayout f17894e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final FrameLayout f17895h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final RecyclerView f17896i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final TextView f17897j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ProgressBar f17898k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public AvailableListViewModel f17899l;

    public a(Object obj, View view, RelativeLayout relativeLayout, FrameLayout frameLayout, RecyclerView recyclerView, TextView textView, ProgressBar progressBar) {
        super(obj, view, 3);
        this.f17894e = relativeLayout;
        this.f17895h = frameLayout;
        this.f17896i = recyclerView;
        this.f17897j = textView;
        this.f17898k = progressBar;
    }

    public abstract void c(AvailableListViewModel availableListViewModel);
}
