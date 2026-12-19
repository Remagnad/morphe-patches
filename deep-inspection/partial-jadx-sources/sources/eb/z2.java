package eb;

import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFullFolderContainer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class z2 implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9660e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OpenFullFolderContainer f9661h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ bb.q f9662i;

    public /* synthetic */ z2(OpenFullFolderContainer openFullFolderContainer, bb.q qVar, int i6) {
        this.f9660e = i6;
        this.f9661h = openFullFolderContainer;
        this.f9662i = qVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f9660e;
        bb.q qVar = this.f9662i;
        OpenFullFolderContainer openFullFolderContainer = this.f9661h;
        switch (i6) {
            case 0:
                int i10 = OpenFullFolderContainer.w;
                gi.k.m(openFullFolderContainer, "this$0");
                gi.k.m(qVar, "$binding");
                LogTagBuildersKt.info(openFullFolderContainer, "click cancel button " + openFullFolderContainer.getViewModel().d0());
                openFullFolderContainer.C(qVar, false);
                openFullFolderContainer.getViewModel().F0(hb.y0.COLOR_CANCEL);
                break;
            default:
                int i11 = OpenFullFolderContainer.w;
                gi.k.m(openFullFolderContainer, "this$0");
                gi.k.m(qVar, "$binding");
                LogTagBuildersKt.info(openFullFolderContainer, "click color button " + openFullFolderContainer.getViewModel().d0());
                OpenFolderTitle title = openFullFolderContainer.getTitle();
                if (title != null) {
                    title.onEditorAction(6);
                }
                openFullFolderContainer.C(qVar, true);
                openFullFolderContainer.getViewModel().F0(hb.y0.COLOR);
                break;
        }
    }
}
