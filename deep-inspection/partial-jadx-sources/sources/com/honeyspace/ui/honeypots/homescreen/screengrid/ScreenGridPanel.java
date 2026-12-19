package com.honeyspace.ui.honeypots.homescreen.screengrid;

import android.content.Context;
import android.graphics.Point;
import android.graphics.drawable.Drawable;
import android.text.SpannableString;
import android.text.style.ImageSpan;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.databinding.DataBindingUtil;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.ui.common.parser.a;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import com.sec.android.app.launcher.R;
import gi.k;
import i4.e;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import mm.j;
import r9.b;
import rb.g;

/* JADX INFO: loaded from: classes2.dex */
public final class ScreenGridPanel extends FrameLayout implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f6917e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Button f6918h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Button f6919i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final j f6920j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final j f6921k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ScreenGridPanel(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6917e = "ScreenGridPanel";
        this.f6920j = e.n(context, 24);
        this.f6921k = k.G(new b(25, this));
    }

    private final GlobalSettingsDataSource getGlobalSettingsDataSource() {
        return (GlobalSettingsDataSource) this.f6920j.getValue();
    }

    private final HomeGridViewModel getGridViewModel() {
        return (HomeGridViewModel) this.f6921k.getValue();
    }

    public final void a(LinearLayout linearLayout, Point point, LifecycleOwner lifecycleOwner, SupportedGridStyle supportedGridStyle, boolean z2) {
        g gVar = (g) DataBindingUtil.inflate(LayoutInflater.from(getContext()), R.layout.screen_grid_button, linearLayout, true);
        gVar.d(getGridViewModel());
        Locale locale = getContext().getResources().getConfiguration().getLocales().get(0);
        String strK = supportedGridStyle.isNeedArabicDigits(locale) ? a.k(supportedGridStyle.toLocaleDigits(point.y, locale), "x", supportedGridStyle.toLocaleDigits(point.x, locale)) : a.k(supportedGridStyle.toLocaleDigits(point.x, locale), "x", supportedGridStyle.toLocaleDigits(point.y, locale));
        TextView textView = gVar.f21586h;
        if (z2) {
            SpannableString spannableString = new SpannableString(android.support.v4.media.e.q(" ", strK));
            Drawable drawable = getResources().getDrawable(R.drawable.homescreen_ic_navi_grid_homeup, null);
            int dimensionPixelSize = getResources().getDimensionPixelSize(R.dimen.screen_grid_panel_grid_button_text_size);
            drawable.setBounds(0, 0, dimensionPixelSize, dimensionPixelSize);
            spannableString.setSpan(new ImageSpan(drawable, 2), 0, 1, 33);
            textView.setText(spannableString);
        } else {
            textView.setText(strK);
        }
        gVar.c(strK);
        gVar.setLifecycleOwner(lifecycleOwner);
        setTag(strK);
    }

    public final void b(LinearLayout linearLayout, LifecycleOwner lifecycleOwner, SupportedGridStyle supportedGridStyle) {
        k.m(lifecycleOwner, "lifeCycleOwner");
        k.m(supportedGridStyle, "supportedGridStyle");
        List<Point> currentHomeSupportedGridList = supportedGridStyle.getCurrentHomeSupportedGridList();
        Iterator<Point> it = currentHomeSupportedGridList.iterator();
        while (it.hasNext()) {
            a(linearLayout, it.next(), lifecycleOwner, supportedGridStyle, false);
        }
        HomeGridViewModel gridViewModel = getGridViewModel();
        if (gridViewModel != null) {
            Point pointA = gridViewModel.a();
            if (currentHomeSupportedGridList.contains(pointA)) {
                return;
            }
            a(linearLayout, pointA, lifecycleOwner, supportedGridStyle, true);
        }
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6917e;
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        if (this.f6918h == null) {
            this.f6918h = (Button) findViewById(R.id.screen_grid_save_button);
        }
        if (this.f6919i == null) {
            this.f6919i = (Button) findViewById(R.id.screen_grid_cancel_button);
        }
        Integer num = (Integer) getGlobalSettingsDataSource().get(GlobalSettingKeys.INSTANCE.getBUTTON_BACKGROUND_ENABLED()).getValue();
        if (num == null || num.intValue() != 0) {
            Button button = this.f6918h;
            if (button != null) {
                button.setBackgroundResource(R.drawable.panel_btn_bg);
            }
            Button button2 = this.f6919i;
            if (button2 != null) {
                button2.setBackgroundResource(R.drawable.panel_btn_bg);
            }
        }
    }

    @Override // android.view.View
    public final void onVisibilityChanged(View view, int i6) {
        k.m(view, "changedView");
        if ((view instanceof ScreenGridPanel) && i6 == 0) {
            bringToFront();
        }
    }
}
