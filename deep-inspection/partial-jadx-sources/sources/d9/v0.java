package d9;

import android.view.View;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.search.ui.honeypot.presentation.content.ContrastTextView;

/* JADX INFO: loaded from: classes.dex */
public abstract class v0 extends ViewDataBinding {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f8593j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ImageView f8594e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ContrastTextView f8595h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public u9.c f8596i;

    public v0(Object obj, View view, ImageView imageView, ContrastTextView contrastTextView) {
        super(obj, view, 0);
        this.f8594e = imageView;
        this.f8595h = contrastTextView;
    }

    public abstract void c(u9.c cVar);
}
