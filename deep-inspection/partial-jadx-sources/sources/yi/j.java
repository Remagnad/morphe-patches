package yi;

import android.content.Context;
import android.view.ViewGroup;
import android.widget.ImageView;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import com.samsung.app.honeyspace.edge.appsedge.ui.folder.viewmodel.AppsEdgeFolderViewModel;
import eb.x2;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends x2 {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ViewGroup f26139r;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(Context context, ViewGroup viewGroup, AppsEdgeFolderViewModel appsEdgeFolderViewModel, FolderIconView folderIconView, OpenFolderFRView openFolderFRView) {
        super(context, viewGroup, appsEdgeFolderViewModel, folderIconView, openFolderFRView);
        gi.k.m(context, "context");
        gi.k.m(appsEdgeFolderViewModel, "viewModel");
        this.f26139r = viewGroup;
    }

    @Override // eb.x2, eb.i1
    public final void a(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
    }

    @Override // eb.n1, eb.i1
    public final void c(HoneyState honeyState, long j10, boolean z2) {
        gi.k.m(honeyState, "state");
        super.c(honeyState, j10, z2);
        this.f26139r.removeView(this.f9493n);
    }

    @Override // eb.x2, eb.i1
    public final void f(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
        ImageView imageView = this.f9493n;
        if (imageView != null) {
            ViewExtensionKt.removeFromParent(imageView);
        }
        this.f9493n = null;
    }
}
