package oa;

import android.view.View;
import android.widget.TextView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.appscreen.presentation.DragGuide;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class m extends ViewDataBinding {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final /* synthetic */ int f18814k = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f18815e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final DragGuide f18816h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public AppscreenViewModel f18817i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public pa.a f18818j;

    public m(Object obj, View view, TextView textView, DragGuide dragGuide) {
        super(obj, view, 1);
        this.f18815e = textView;
        this.f18816h = dragGuide;
    }

    public abstract void c(pa.a aVar);

    public abstract void d(AppscreenViewModel appscreenViewModel);
}
