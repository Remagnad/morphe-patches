package sc;

import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class o extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f22467e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Integer f22468h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Boolean f22469i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Float f22470j;

    public o(Object obj, View view, FrameLayout frameLayout) {
        super(obj, view, 0);
        this.f22467e = frameLayout;
    }

    public abstract void c(Boolean bool);

    public abstract void d(Float f10);

    public abstract void e(Integer num);
}
