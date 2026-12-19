package ef;

import android.view.View;
import androidx.core.widget.NestedScrollView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandContainer;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c0 extends ViewDataBinding {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i f9725e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ListExpandContainer f9726h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final NestedScrollView f9727i;

    public c0(Object obj, View view, i iVar, ListExpandContainer listExpandContainer, NestedScrollView nestedScrollView) {
        super(obj, view, 1);
        this.f9725e = iVar;
        this.f9726h = listExpandContainer;
        this.f9727i = nestedScrollView;
    }
}
