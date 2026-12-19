package rf;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.ui.common.iconview.IconView;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f21673i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final IconView f21674e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public IconItem f21675h;

    public a(Object obj, View view, IconView iconView) {
        super(obj, view, 10);
        this.f21674e = iconView;
    }

    public final IconItem c() {
        return this.f21675h;
    }

    public abstract void d(IconItem iconItem);
}
