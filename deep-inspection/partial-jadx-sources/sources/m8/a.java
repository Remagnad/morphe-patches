package m8;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.core.background.CapturedBlurView;
import i8.j;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f17558i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CapturedBlurView f17559e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public j f17560h;

    public a(Object obj, View view, CapturedBlurView capturedBlurView) {
        super(obj, view, 1);
        this.f17559e = capturedBlurView;
    }

    public abstract void c(j jVar);
}
