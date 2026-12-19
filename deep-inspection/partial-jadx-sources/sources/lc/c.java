package lc;

import android.view.View;
import android.widget.EditText;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.overlayapps.viewmodel.OverlayAppsViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final EditText f16836e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f16837h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ImageButton f16838i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final RelativeLayout f16839j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public OverlayAppsViewModel f16840k;

    public c(Object obj, View view, EditText editText, LinearLayout linearLayout, ImageButton imageButton, RelativeLayout relativeLayout) {
        super(obj, view, 1);
        this.f16836e = editText;
        this.f16837h = linearLayout;
        this.f16838i = imageButton;
        this.f16839j = relativeLayout;
    }

    public abstract void c(OverlayAppsViewModel overlayAppsViewModel);
}
