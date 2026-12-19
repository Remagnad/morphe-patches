package kf;

import android.view.View;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i extends ViewDataBinding {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f16501l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f16502e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public WorkspaceViewModel f16503h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public WorkspaceFastRecyclerViewModel f16504i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public of.a f16505j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public View.OnClickListener f16506k;

    public i(Object obj, View view, ImageView imageView) {
        super(obj, view, 6);
        this.f16502e = imageView;
    }

    public abstract void c(of.a aVar);

    public abstract void d(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel);

    public abstract void e(View.OnClickListener onClickListener);

    public abstract void f(WorkspaceViewModel workspaceViewModel);
}
