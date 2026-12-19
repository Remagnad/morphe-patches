package eb;

import android.view.View;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle;
import com.honeyspace.ui.honeypots.folder.presentation.OpenPopupFolderContainer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class i3 implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9404e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OpenPopupFolderContainer f9405h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ bb.s f9406i;

    public /* synthetic */ i3(OpenPopupFolderContainer openPopupFolderContainer, bb.s sVar, int i6) {
        this.f9404e = i6;
        this.f9405h = openPopupFolderContainer;
        this.f9406i = sVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f9404e;
        bb.s sVar = this.f9406i;
        OpenPopupFolderContainer openPopupFolderContainer = this.f9405h;
        switch (i6) {
            case 0:
                int i10 = OpenPopupFolderContainer.f6819u;
                gi.k.m(openPopupFolderContainer, "this$0");
                gi.k.m(sVar, "$binding");
                OpenFolderTitle title = openPopupFolderContainer.getTitle();
                if (title != null) {
                    title.onEditorAction(6);
                }
                openPopupFolderContainer.z(sVar, true);
                openPopupFolderContainer.getViewModel().F0(hb.y0.COLOR);
                break;
            default:
                int i11 = OpenPopupFolderContainer.f6819u;
                gi.k.m(openPopupFolderContainer, "this$0");
                gi.k.m(sVar, "$binding");
                openPopupFolderContainer.z(sVar, false);
                openPopupFolderContainer.getViewModel().F0(hb.y0.COLOR_CANCEL);
                break;
        }
    }
}
