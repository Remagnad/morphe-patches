package ec;

import android.view.View;
import android.widget.FrameLayout;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.sdk.source.entity.IconItem;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k extends ViewDataBinding {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f9691i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f9692e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public IconItem f9693h;

    public k(Object obj, View view, FrameLayout frameLayout) {
        super(obj, view, 1);
        this.f9692e = frameLayout;
    }

    public abstract void c(IconItem iconItem);
}
