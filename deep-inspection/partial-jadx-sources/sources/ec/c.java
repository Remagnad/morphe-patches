package ec;

import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.sdk.source.entity.IconItem;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends ViewDataBinding {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f9669j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f9670e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f9671h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public IconItem f9672i;

    public c(Object obj, View view, FrameLayout frameLayout, TextView textView) {
        super(obj, view, 0);
        this.f9670e = frameLayout;
        this.f9671h = textView;
    }
}
