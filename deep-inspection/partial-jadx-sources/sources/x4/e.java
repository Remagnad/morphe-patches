package x4;

import android.graphics.Insets;
import android.view.View;
import android.view.WindowInsets;
import com.android.quickstep.RecentsActivity;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.Honey;
import com.sec.android.app.launcher.apppicker.AppPickerActivity;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e implements View.OnApplyWindowInsetsListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25155a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ androidx.activity.i f25156b;

    public /* synthetic */ e(androidx.activity.i iVar, int i6) {
        this.f25155a = i6;
        this.f25156b = iVar;
    }

    @Override // android.view.View.OnApplyWindowInsetsListener
    public final WindowInsets onApplyWindowInsets(View view, WindowInsets windowInsets) {
        int i6 = this.f25155a;
        androidx.activity.i iVar = this.f25156b;
        switch (i6) {
            case 0:
                RecentsActivity recentsActivity = (RecentsActivity) iVar;
                k.l(windowInsets, "insets");
                int i10 = RecentsActivity.f4833n;
                recentsActivity.getClass();
                Insets insetsIgnoringVisibility = windowInsets.getInsetsIgnoringVisibility(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                WindowBounds windowBound = recentsActivity.d().getWindowBound(recentsActivity);
                LogTagBuildersKt.info(recentsActivity, "onApplyWindowInsets, " + windowBound.getInsetsIgnoreCutout() + " -> " + insetsIgnoringVisibility);
                if (!k.d(insetsIgnoringVisibility, windowBound.getInsetsIgnoreCutout())) {
                    LogTagBuildersKt.warn(recentsActivity, "onApplyWindowInsets, update windowBounds");
                    windowBound.update(recentsActivity);
                    Honey honey = recentsActivity.f4835k;
                    if (honey != null) {
                        honey.onUpdateWindowBounds();
                    }
                }
                break;
            default:
                AppPickerActivity appPickerActivity = (AppPickerActivity) iVar;
                k.l(windowInsets, "insets");
                int i11 = AppPickerActivity.f8132o;
                appPickerActivity.getClass();
                Insets insetsIgnoringVisibility2 = windowInsets.getInsetsIgnoringVisibility(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
                WindowBounds windowBound2 = appPickerActivity.i().getWindowBound(appPickerActivity);
                LogTagBuildersKt.info(appPickerActivity, "onApplyWindowInsets, " + windowBound2.getInsetsIgnoreCutout() + " -> " + insetsIgnoringVisibility2);
                if (!k.d(insetsIgnoringVisibility2, windowBound2.getInsetsIgnoreCutout())) {
                    LogTagBuildersKt.warn(appPickerActivity, "onApplyWindowInsets, update windowBounds");
                    windowBound2.update(appPickerActivity);
                    Honey honey2 = appPickerActivity.f8134k;
                    if (honey2 != null) {
                        honey2.onUpdateWindowBounds();
                    }
                }
                break;
        }
        return windowInsets;
    }
}
