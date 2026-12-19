package sc;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageButton f22432e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final FrameLayout f22433h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Integer f22434i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Boolean f22435j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Float f22436k;

    public e(Object obj, View view, ImageButton imageButton, FrameLayout frameLayout) {
        super(obj, view, 0);
        this.f22432e = imageButton;
        this.f22433h = frameLayout;
    }

    public abstract void c(Boolean bool);

    public abstract void d(Float f10);

    public abstract void e(Integer num);
}
