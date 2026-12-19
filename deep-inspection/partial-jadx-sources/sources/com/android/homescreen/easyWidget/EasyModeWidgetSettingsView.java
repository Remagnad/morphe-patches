package com.android.homescreen.easyWidget;

import android.content.Context;
import android.content.Intent;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.source.EasyModeWidgetDataSource;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import p4.e;
import p4.j;
import p4.k;
import p4.m;

/* JADX INFO: loaded from: classes.dex */
public final class EasyModeWidgetSettingsView extends LinearLayout {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final /* synthetic */ int f4745p = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public m f4746e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4747h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public TextView f4748i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public SeekBar f4749j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public FrameLayout f4750k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Switch f4751l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public LinearLayout f4752m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public RadioGroup f4753n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public EasyModeWidgetDataSource f4754o;

    public EasyModeWidgetSettingsView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
    }

    private final void setTheme(k kVar) {
        View viewFindViewById = findViewById(kVar.f19681a == 0 ? R.id.radio_white : R.id.radio_black);
        gi.k.l(viewFindViewById, "findViewById(\n          …k\n            }\n        )");
        ((RadioButton) viewFindViewById).setChecked(true);
    }

    private final void setTransparency(int i6) {
        SeekBar seekBar = this.f4749j;
        if (seekBar == null) {
            gi.k.Z("seekBar");
            throw null;
        }
        seekBar.setProgress(i6);
        TextView textView = this.f4748i;
        if (textView != null) {
            textView.setText(a(i6));
        } else {
            gi.k.Z("currentTransparencyTextView");
            throw null;
        }
    }

    public final String a(int i6) {
        String str = String.format(getContext().getString(R.string.easy_mode_widget_settings_transparency_text), Integer.valueOf((i6 * 100) / ScoverState.TYPE_NFC_SMART_COVER));
        gi.k.l(str, "format(\n            cont…MAX_TRANSPARENT\n        )");
        return str;
    }

    public final void b(boolean z2) {
        boolean z3 = true;
        if (z2) {
            Context context = getContext();
            gi.k.l(context, "context");
            if ((context.getResources().getConfiguration().uiMode & 48) == 32) {
                z3 = false;
            }
        }
        SeekBar seekBar = this.f4749j;
        if (seekBar == null) {
            gi.k.Z("seekBar");
            throw null;
        }
        if (seekBar.isEnabled() != z3) {
            SeekBar seekBar2 = this.f4749j;
            if (seekBar2 == null) {
                gi.k.Z("seekBar");
                throw null;
            }
            seekBar2.setEnabled(z3);
            TextView textView = this.f4748i;
            if (textView == null) {
                gi.k.Z("currentTransparencyTextView");
                throw null;
            }
            textView.setEnabled(z3);
            findViewById(R.id.widget_setting_radio_label).setEnabled(z3);
            findViewById(R.id.radio_white).setEnabled(z3);
            findViewById(R.id.radio_black).setEnabled(z3);
        }
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new e(this, z2, null), 3, null);
        if (z3) {
            d();
        } else {
            e(k.f19680c, 0);
        }
        c();
    }

    public final void c() {
        Intent intent = new Intent();
        intent.setPackage(WidgetSearchProvider.LAUNCHER_PACKAGE);
        intent.setAction("com.sec.android.app.launcher.ACTION_EASY_MODE_WIDGET_SETTINGS_CHANGED");
        intent.putExtra("appWidgetId", this.f4747h);
        getContext().sendBroadcast(intent);
    }

    public final void d() {
        EasyModeWidgetDataSource easyModeWidgetDataSource = this.f4754o;
        if (easyModeWidgetDataSource == null) {
            gi.k.Z("dataSource");
            throw null;
        }
        easyModeWidgetDataSource.getTheme().getValue();
        EasyModeWidgetDataSource easyModeWidgetDataSource2 = this.f4754o;
        if (easyModeWidgetDataSource2 == null) {
            gi.k.Z("dataSource");
            throw null;
        }
        int iIntValue = easyModeWidgetDataSource2.getTransparency().getValue().intValue();
        EasyModeWidgetDataSource easyModeWidgetDataSource3 = this.f4754o;
        if (easyModeWidgetDataSource3 == null) {
            gi.k.Z("dataSource");
            throw null;
        }
        k kVar = easyModeWidgetDataSource3.getTheme().getValue().intValue() == 0 ? k.f19679b : k.f19680c;
        setTheme(kVar);
        setTransparency(iIntValue);
        m mVar = this.f4746e;
        if (mVar == null) {
            gi.k.Z("widgetPreview");
            throw null;
        }
        EasyModeWidgetDataSource easyModeWidgetDataSource4 = this.f4754o;
        if (easyModeWidgetDataSource4 == null) {
            gi.k.Z("dataSource");
            throw null;
        }
        mVar.c(easyModeWidgetDataSource4.getWidgetType().getValue().intValue());
        e(kVar, iIntValue);
    }

    public final void e(k kVar, int i6) {
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new j(this, new z(), kVar, i6, null), 3, null);
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        View viewFindViewById = findViewById(R.id.widget_settings_seek_bar_text);
        gi.k.l(viewFindViewById, "findViewById(R.id.widget_settings_seek_bar_text)");
        this.f4748i = (TextView) viewFindViewById;
        View viewFindViewById2 = findViewById(R.id.widget_settings_seek_bar);
        gi.k.l(viewFindViewById2, "findViewById(R.id.widget_settings_seek_bar)");
        this.f4749j = (SeekBar) viewFindViewById2;
        View viewFindViewById3 = findViewById(R.id.switch_go_dark);
        gi.k.l(viewFindViewById3, "findViewById(R.id.switch_go_dark)");
        this.f4751l = (Switch) viewFindViewById3;
        View viewFindViewById4 = findViewById(R.id.layout_go_dark);
        gi.k.l(viewFindViewById4, "findViewById(R.id.layout_go_dark)");
        this.f4752m = (LinearLayout) viewFindViewById4;
        View viewFindViewById5 = findViewById(R.id.radioGroup);
        gi.k.l(viewFindViewById5, "findViewById(R.id.radioGroup)");
        this.f4753n = (RadioGroup) viewFindViewById5;
    }

    public final void setDataSource(EasyModeWidgetDataSource easyModeWidgetDataSource) {
        gi.k.m(easyModeWidgetDataSource, "_dataSource");
        this.f4754o = easyModeWidgetDataSource;
    }
}
