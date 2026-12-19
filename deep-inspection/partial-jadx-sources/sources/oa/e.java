package oa;

import android.view.View;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.ui.honeypots.appscreen.presentation.AppscreenContainerView;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e extends ViewDataBinding {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f18781j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final AppscreenContainerView f18782e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final u f18783h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public AppscreenViewModel f18784i;

    public e(Object obj, View view, AppscreenContainerView appscreenContainerView, u uVar) {
        super(obj, view, 10);
        this.f18782e = appscreenContainerView;
        this.f18783h = uVar;
    }

    public abstract void c(AppscreenViewModel appscreenViewModel);
}
