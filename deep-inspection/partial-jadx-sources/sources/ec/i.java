package ec;

import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.RecyclerView;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f9687e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final RecyclerView f9688h;

    public i(Object obj, View view, FrameLayout frameLayout, RecyclerView recyclerView) {
        super(obj, view, 0);
        this.f9687e = frameLayout;
        this.f9688h = recyclerView;
    }
}
