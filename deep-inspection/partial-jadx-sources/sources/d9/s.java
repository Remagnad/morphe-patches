package d9;

import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class s extends ViewDataBinding {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final /* synthetic */ int f8569m = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f8570e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final LinearLayout f8571h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ImageView f8572i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ContrastTextView f8573j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public u9.c f8574k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Boolean f8575l;

    public s(Object obj, View view, ImageView imageView, LinearLayout linearLayout, ImageView imageView2, ContrastTextView contrastTextView) {
        super(obj, view, 0);
        this.f8570e = imageView;
        this.f8571h = linearLayout;
        this.f8572i = imageView2;
        this.f8573j = contrastTextView;
    }

    public abstract void c(Boolean bool);

    public abstract void d(u9.c cVar);
}
