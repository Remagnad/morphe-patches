package d9;

import android.view.View;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class u extends ViewDataBinding {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final /* synthetic */ int f8580m = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f8581e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ImageView f8582h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ImageView f8583i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ContrastTextView f8584j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ContrastTextView f8585k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public u9.c f8586l;

    public u(Object obj, View view, ImageView imageView, ImageView imageView2, ImageView imageView3, ContrastTextView contrastTextView, ContrastTextView contrastTextView2) {
        super(obj, view, 1);
        this.f8581e = imageView;
        this.f8582h = imageView2;
        this.f8583i = imageView3;
        this.f8584j = contrastTextView;
        this.f8585k = contrastTextView2;
    }

    public abstract void c(u9.c cVar);
}
