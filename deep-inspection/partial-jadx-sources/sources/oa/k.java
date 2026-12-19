package oa;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.appscreen.presentation.DragGuide;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class k extends ViewDataBinding {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f18806j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final DragGuide f18807e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AppscreenViewModel f18808h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public pa.a f18809i;

    public k(Object obj, View view, DragGuide dragGuide) {
        super(obj, view, 1);
        this.f18807e = dragGuide;
    }

    public abstract void c(pa.a aVar);

    public abstract void d(AppscreenViewModel appscreenViewModel);
}
