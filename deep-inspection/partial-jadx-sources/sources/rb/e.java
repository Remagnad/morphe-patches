package rb;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.homescreen.pageedit.PageEditPanel;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomescreenViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final PageEditPanel f21577e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public HomescreenViewModel f21578h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public wb.d f21579i;

    public e(Object obj, View view, PageEditPanel pageEditPanel) {
        super(obj, view, 6);
        this.f21577e = pageEditPanel;
    }

    public abstract void c(HomescreenViewModel homescreenViewModel);
}
