package p4;

import android.content.Context;
import android.content.res.Resources;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import com.android.homescreen.easyWidget.EasyModeWidgetSettingsActivity;
import com.android.homescreen.easyWidget.EasyModeWidgetSettingsView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class b implements ViewTreeObserver.OnGlobalLayoutListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f19653e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f19654h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f19655i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ EasyModeWidgetSettingsActivity f19656j;

    public b(EasyModeWidgetSettingsActivity easyModeWidgetSettingsActivity, FrameLayout frameLayout) {
        this.f19656j = easyModeWidgetSettingsActivity;
        this.f19653e = frameLayout;
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public final void onGlobalLayout() {
        int dimensionPixelSize;
        int dimensionPixelSize2;
        FrameLayout frameLayout = this.f19653e;
        int measuredWidth = frameLayout.getMeasuredWidth();
        int measuredHeight = frameLayout.getMeasuredHeight();
        boolean z2 = (this.f19654h == measuredWidth && this.f19655i == measuredHeight) ? false : true;
        EasyModeWidgetSettingsActivity easyModeWidgetSettingsActivity = this.f19656j;
        gi.k.m(easyModeWidgetSettingsActivity, "context");
        if (!(easyModeWidgetSettingsActivity.getResources().getConfiguration().orientation == 2)) {
            ViewGroup.LayoutParams layoutParams = frameLayout.getLayoutParams();
            gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
            LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
            int dimensionPixelSize3 = easyModeWidgetSettingsActivity.getResources().getDimensionPixelSize(R.dimen.easy_mode_widget_settings_preview_container_height);
            if (!z2 && dimensionPixelSize3 == measuredHeight) {
                return;
            }
            this.f19654h = measuredWidth;
            this.f19655i = dimensionPixelSize3;
            layoutParams2.height = dimensionPixelSize3;
            frameLayout.setLayoutParams(layoutParams2);
        } else {
            if (!z2) {
                return;
            }
            this.f19654h = measuredWidth;
            this.f19655i = measuredHeight;
        }
        EasyModeWidgetSettingsView easyModeWidgetSettingsView = easyModeWidgetSettingsActivity.f4744i;
        if (easyModeWidgetSettingsView == null) {
            gi.k.Z("mSettingsView");
            throw null;
        }
        int i6 = this.f19654h;
        int i10 = this.f19655i;
        Resources resources = easyModeWidgetSettingsView.getResources();
        Context context = easyModeWidgetSettingsView.getContext();
        gi.k.l(context, "context");
        if (context.getResources().getConfiguration().orientation == 2) {
            dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.easy_mode_widget_settings_preview_width_land);
            dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.easy_mode_widget_settings_preview_height_land);
        } else {
            dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.easy_mode_widget_settings_preview_width);
            dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.easy_mode_widget_settings_preview_height);
        }
        int i11 = (i6 - dimensionPixelSize) / 2;
        int i12 = (i10 - dimensionPixelSize2) / 2;
        FrameLayout frameLayout2 = easyModeWidgetSettingsView.f4750k;
        if (frameLayout2 != null) {
            frameLayout2.setPadding(i11, i12, i11, i12);
        } else {
            gi.k.Z("previewContainer");
            throw null;
        }
    }
}
