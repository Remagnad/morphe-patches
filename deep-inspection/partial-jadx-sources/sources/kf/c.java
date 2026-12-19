package kf;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.workspace.presentation.MinusOneEditPage;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ int f16475l = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final MinusOneEditPage f16476e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final g f16477h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public WorkspaceViewModel f16478i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public WorkspaceFastRecyclerViewModel f16479j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public of.a f16480k;

    public c(Object obj, View view, MinusOneEditPage minusOneEditPage, g gVar) {
        super(obj, view, 8);
        this.f16476e = minusOneEditPage;
        this.f16477h = gVar;
    }

    public abstract void c(of.a aVar);

    public abstract void d(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel);

    public abstract void e(WorkspaceViewModel workspaceViewModel);
}
