package ga;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistCellLayout;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f12085i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ApplistCellLayout f12086e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ApplistViewModel f12087h;

    public a(Object obj, View view, ApplistCellLayout applistCellLayout) {
        super(obj, view, 9);
        this.f12086e = applistCellLayout;
    }

    public abstract void c(ApplistViewModel applistViewModel);
}
