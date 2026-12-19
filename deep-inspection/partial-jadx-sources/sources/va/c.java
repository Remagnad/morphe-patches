package va;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import androidx.picker.widget.SeslAppPickerSelectLayout;
import com.honeyspace.ui.honeypots.appspicker.viewmodel.AppsPickerViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f24397i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final SeslAppPickerSelectLayout f24398e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AppsPickerViewModel f24399h;

    public c(Object obj, View view, SeslAppPickerSelectLayout seslAppPickerSelectLayout) {
        super(obj, view, 0);
        this.f24398e = seslAppPickerSelectLayout;
    }

    public abstract void c(AppsPickerViewModel appsPickerViewModel);
}
