package kf;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k extends ViewDataBinding {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final /* synthetic */ int f16509o = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f16510e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final WorkspaceCellLayout f16511h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public WorkspaceViewModel f16512i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public WorkspaceFastRecyclerViewModel f16513j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public PageReorder f16514k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public of.a f16515l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Integer f16516m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public HoneyPot f16517n;

    public k(Object obj, View view, a aVar, WorkspaceCellLayout workspaceCellLayout) {
        super(obj, view, 9);
        this.f16510e = aVar;
        this.f16511h = workspaceCellLayout;
    }

    public abstract void c(of.a aVar);

    public abstract void d(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel);

    public abstract void e(WorkspaceViewModel workspaceViewModel);
}
