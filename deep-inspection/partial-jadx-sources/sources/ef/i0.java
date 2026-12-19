package ef;

import android.view.View;
import android.widget.EditText;
import android.widget.FrameLayout;
import androidx.appcompat.widget.AppCompatImageButton;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.widgetlist.presentation.VoiceSearchIcon;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class i0 extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f9772e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final AppCompatImageButton f9773h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final EditText f9774i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final VoiceSearchIcon f9775j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public WidgetListViewModel f9776k;

    public i0(Object obj, View view, FrameLayout frameLayout, AppCompatImageButton appCompatImageButton, EditText editText, VoiceSearchIcon voiceSearchIcon) {
        super(obj, view, 1);
        this.f9772e = frameLayout;
        this.f9773h = appCompatImageButton;
        this.f9774i = editText;
        this.f9775j = voiceSearchIcon;
    }

    public abstract void c(WidgetListViewModel widgetListViewModel);
}
