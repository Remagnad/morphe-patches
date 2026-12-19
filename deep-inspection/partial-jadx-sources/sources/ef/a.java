package ef;

import android.view.View;
import android.widget.FrameLayout;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f9713i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AppCompatTextView f9714e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final FrameLayout f9715h;

    public a(Object obj, View view, AppCompatTextView appCompatTextView, FrameLayout frameLayout) {
        super(obj, view, 0);
        this.f9714e = appCompatTextView;
        this.f9715h = frameLayout;
    }
}
