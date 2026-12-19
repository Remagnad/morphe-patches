package eb;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderPalette;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFullFolderContainer;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class y2 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9647e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OpenFullFolderContainer f9648h;

    public /* synthetic */ y2(OpenFullFolderContainer openFullFolderContainer, int i6) {
        this.f9647e = i6;
        this.f9648h = openFullFolderContainer;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f9647e;
        OpenFullFolderContainer openFullFolderContainer = this.f9648h;
        switch (i6) {
            case 0:
                OpenFullFolderContainer.y(openFullFolderContainer);
                break;
            default:
                int i10 = OpenFullFolderContainer.w;
                gi.k.m(openFullFolderContainer, "this$0");
                bb.q qVar = openFullFolderContainer.f6815s;
                if (qVar != null) {
                    ViewDataBinding binding = qVar.f3722o.getBinding();
                    gi.k.k(binding, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding");
                    hb.i0 viewModel = openFullFolderContainer.getViewModel();
                    OpenFolderPalette openFolderPalette = ((bb.k) binding).f3702l;
                    View childAt = openFolderPalette.getChildAt(5);
                    gi.k.l(childAt, "it.getChildAt(COLOR_PICKER_BUTTON_NUM)");
                    openFolderPalette.f(childAt, viewModel);
                }
                break;
        }
    }
}
