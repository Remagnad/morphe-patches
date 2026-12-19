package ka;

import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class s implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16360e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderIconView f16361h;

    public /* synthetic */ s(FolderIconView folderIconView, int i6) {
        this.f16360e = i6;
        this.f16361h = folderIconView;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f16360e;
        FolderIconView folderIconView = this.f16361h;
        switch (i6) {
            case 0:
                int i10 = ApplistCellLayout.f6586t;
                gi.k.m(folderIconView, "$it");
                folderIconView.performClick();
                break;
            case 1:
                int i11 = ApplistCellLayout.f6586t;
                gi.k.m(folderIconView, "$it");
                folderIconView.performClick();
                break;
            case 2:
                gi.k.m(folderIconView, "$openFolderView");
                folderIconView.performClick();
                break;
            case 3:
                int i12 = WorkspaceCellLayout.I;
                folderIconView.performClick();
                break;
            default:
                int i13 = androidx.recyclerview.widget.n.f3296n;
                folderIconView.performClick();
                break;
        }
    }
}
