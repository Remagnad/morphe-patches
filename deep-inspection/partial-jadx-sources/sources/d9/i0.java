package d9;

import android.view.View;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;

/* JADX INFO: loaded from: classes.dex */
public abstract class i0 extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f8465e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final EditText f8466h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final FrameLayout f8467i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ImageView f8468j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ImageView f8469k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public InputViewModel f8470l;

    public i0(Object obj, View view, ImageView imageView, EditText editText, FrameLayout frameLayout, ImageView imageView2, ImageView imageView3) {
        super(obj, view, 4);
        this.f8465e = imageView;
        this.f8466h = editText;
        this.f8467i = frameLayout;
        this.f8468j = imageView2;
        this.f8469k = imageView3;
    }

    public abstract void c(InputViewModel inputViewModel);
}
