package of;

import android.app.Activity;
import android.content.Context;
import com.honeyspace.ui.common.dialog.DeletePageDialog;
import com.honeyspace.ui.honeypots.workspace.presentation.DeletePageLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Context f18981e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DeletePageLayout f18982h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WorkspaceViewModel f18983i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(Context context, DeletePageLayout deletePageLayout, WorkspaceViewModel workspaceViewModel) {
        super(0);
        this.f18981e = context;
        this.f18982h = deletePageLayout;
        this.f18983i = workspaceViewModel;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        if (!DeletePageDialog.Companion.isDialogActive()) {
            DeletePageDialog deletePageDialog = new DeletePageDialog();
            DeletePageLayout deletePageLayout = this.f18982h;
            WorkspaceViewModel workspaceViewModel = this.f18983i;
            DeletePageDialog deletePageDialogDoOnCancel = deletePageDialog.doOnDelete(new i1.a(27, deletePageLayout, workspaceViewModel)).doOnCancel(new b(workspaceViewModel, 0));
            Context context = this.f18981e;
            gi.k.k(context, "null cannot be cast to non-null type android.app.Activity");
            deletePageDialogDoOnCancel.show(((Activity) context).getFragmentManager(), "");
        }
        return mm.n.f17980a;
    }
}
