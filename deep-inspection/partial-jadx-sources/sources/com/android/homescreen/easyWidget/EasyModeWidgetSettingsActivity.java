package com.android.homescreen.easyWidget;

import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.window.OnBackInvokedCallback;
import com.android.homescreen.easyWidget.EasyModeWidgetSettingsView;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.source.EasyModeWidgetDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.sec.android.app.launcher.R;
import fe.g;
import g1.y;
import gi.k;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import mm.j;
import p4.d;
import p4.h;
import p4.m;
import t5.f;

/* JADX INFO: loaded from: classes.dex */
public final class EasyModeWidgetSettingsActivity extends androidx.appcompat.app.a implements OnBackInvokedCallback {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final /* synthetic */ int f4741j = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final j f4742e = k.G(new y(7, this));

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f4743h = k.G(new b(this));

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public EasyModeWidgetSettingsView f4744i;

    public interface a {
    }

    public final int h() {
        return ((Number) this.f4742e.getValue()).intValue();
    }

    @Override // android.window.OnBackInvokedCallback
    public final void onBackInvoked() {
        Intent intent = new Intent();
        intent.putExtra("appWidgetId", h());
        setResult(-1, intent);
        finish();
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (h() == 0) {
            finish();
            return;
        }
        View viewInflate = getLayoutInflater().inflate(R.layout.easy_mode_widget_settings_activity, (ViewGroup) null, false);
        int i6 = R.id.easy_mode_widget_preview;
        FrameLayout frameLayout = (FrameLayout) f.k(R.id.easy_mode_widget_preview, viewInflate);
        if (frameLayout != null) {
            int i10 = R.id.widget_bottom_layout;
            View viewK = f.k(R.id.widget_bottom_layout, viewInflate);
            if (viewK != null) {
                int i11 = R.id.go_dark_text;
                if (((TextView) f.k(R.id.go_dark_text, viewK)) != null) {
                    i11 = R.id.layout_go_dark;
                    if (((LinearLayout) f.k(R.id.layout_go_dark, viewK)) != null) {
                        i11 = R.id.radio_black;
                        if (((RadioButton) f.k(R.id.radio_black, viewK)) != null) {
                            i11 = R.id.radioGroup;
                            if (((RadioGroup) f.k(R.id.radioGroup, viewK)) != null) {
                                i11 = R.id.radio_white;
                                if (((RadioButton) f.k(R.id.radio_white, viewK)) != null) {
                                    i11 = R.id.switch_go_dark;
                                    if (((Switch) f.k(R.id.switch_go_dark, viewK)) != null) {
                                        i11 = R.id.widget_bottom_container;
                                        if (((LinearLayout) f.k(R.id.widget_bottom_container, viewK)) != null) {
                                            i11 = R.id.widget_setting_radio_label;
                                            if (((TextView) f.k(R.id.widget_setting_radio_label, viewK)) != null) {
                                                i11 = R.id.widget_settings_seek_bar;
                                                if (((SeekBar) f.k(R.id.widget_settings_seek_bar, viewK)) != null) {
                                                    i11 = R.id.widget_settings_seek_bar_text;
                                                    if (((TextView) f.k(R.id.widget_settings_seek_bar_text, viewK)) != null) {
                                                        i10 = R.id.widget_setting_action_bar;
                                                        View viewK2 = f.k(R.id.widget_setting_action_bar, viewInflate);
                                                        if (viewK2 != null) {
                                                            int i12 = R.id.action_bar_title;
                                                            TextView textView = (TextView) f.k(R.id.action_bar_title, viewK2);
                                                            if (textView != null) {
                                                                i12 = R.id.action_home;
                                                                ImageButton imageButton = (ImageButton) f.k(R.id.action_home, viewK2);
                                                                if (imageButton != null) {
                                                                    g gVar = new g((LinearLayout) viewK2, textView, imageButton, 14);
                                                                    EasyModeWidgetSettingsView easyModeWidgetSettingsView = (EasyModeWidgetSettingsView) viewInflate;
                                                                    k.l(easyModeWidgetSettingsView, "binding.root");
                                                                    this.f4744i = easyModeWidgetSettingsView;
                                                                    easyModeWidgetSettingsView.setDataSource(((PreferenceDataSource) this.f4743h.getValue()).getEasyModeWidgetDataSource(h()));
                                                                    EasyModeWidgetSettingsView easyModeWidgetSettingsView2 = this.f4744i;
                                                                    if (easyModeWidgetSettingsView2 == null) {
                                                                        k.Z("mSettingsView");
                                                                        throw null;
                                                                    }
                                                                    setContentView(easyModeWidgetSettingsView2);
                                                                    EasyModeWidgetSettingsView easyModeWidgetSettingsView3 = this.f4744i;
                                                                    if (easyModeWidgetSettingsView3 == null) {
                                                                        k.Z("mSettingsView");
                                                                        throw null;
                                                                    }
                                                                    easyModeWidgetSettingsView3.getViewTreeObserver().addOnGlobalLayoutListener(new p4.b(this, frameLayout));
                                                                    final EasyModeWidgetSettingsView easyModeWidgetSettingsView4 = this.f4744i;
                                                                    if (easyModeWidgetSettingsView4 == null) {
                                                                        k.Z("mSettingsView");
                                                                        throw null;
                                                                    }
                                                                    easyModeWidgetSettingsView4.f4747h = h();
                                                                    Context context = easyModeWidgetSettingsView4.getContext();
                                                                    k.l(context, "context");
                                                                    m mVar = new m(context, true);
                                                                    easyModeWidgetSettingsView4.f4746e = mVar;
                                                                    int i13 = easyModeWidgetSettingsView4.f4747h;
                                                                    EasyModeWidgetDataSource easyModeWidgetDataSource = easyModeWidgetSettingsView4.f4754o;
                                                                    if (easyModeWidgetDataSource == null) {
                                                                        k.Z("dataSource");
                                                                        throw null;
                                                                    }
                                                                    mVar.b(easyModeWidgetDataSource, i13);
                                                                    View viewFindViewById = easyModeWidgetSettingsView4.findViewById(R.id.easy_mode_widget_preview);
                                                                    k.l(viewFindViewById, "findViewById(R.id.easy_mode_widget_preview)");
                                                                    easyModeWidgetSettingsView4.f4750k = (FrameLayout) viewFindViewById;
                                                                    RadioGroup radioGroup = easyModeWidgetSettingsView4.f4753n;
                                                                    if (radioGroup == null) {
                                                                        k.Z("themeRadioGroup");
                                                                        throw null;
                                                                    }
                                                                    radioGroup.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: p4.c
                                                                        @Override // android.widget.RadioGroup.OnCheckedChangeListener
                                                                        public final void onCheckedChanged(RadioGroup radioGroup2, int i14) {
                                                                            int i15 = EasyModeWidgetSettingsView.f4745p;
                                                                            EasyModeWidgetSettingsView easyModeWidgetSettingsView5 = easyModeWidgetSettingsView4;
                                                                            gi.k.m(easyModeWidgetSettingsView5, "this$0");
                                                                            k kVar = i14 == R.id.radio_black ? k.f19680c : k.f19679b;
                                                                            BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(easyModeWidgetSettingsView5), null, null, new f(easyModeWidgetSettingsView5, kVar, null), 3, null);
                                                                            EasyModeWidgetDataSource easyModeWidgetDataSource2 = easyModeWidgetSettingsView5.f4754o;
                                                                            if (easyModeWidgetDataSource2 == null) {
                                                                                gi.k.Z("dataSource");
                                                                                throw null;
                                                                            }
                                                                            easyModeWidgetSettingsView5.e(kVar, easyModeWidgetDataSource2.getTransparency().getValue().intValue());
                                                                            easyModeWidgetSettingsView5.c();
                                                                        }
                                                                    });
                                                                    SeekBar seekBar = easyModeWidgetSettingsView4.f4749j;
                                                                    if (seekBar == null) {
                                                                        k.Z("seekBar");
                                                                        throw null;
                                                                    }
                                                                    seekBar.setOnSeekBarChangeListener(new h(easyModeWidgetSettingsView4));
                                                                    Switch r10 = easyModeWidgetSettingsView4.f4751l;
                                                                    if (r10 == null) {
                                                                        k.Z("darkSwitch");
                                                                        throw null;
                                                                    }
                                                                    r10.setOnCheckedChangeListener(new d(0, easyModeWidgetSettingsView4));
                                                                    LinearLayout linearLayout = easyModeWidgetSettingsView4.f4752m;
                                                                    if (linearLayout == null) {
                                                                        k.Z("darkSwitchContainer");
                                                                        throw null;
                                                                    }
                                                                    linearLayout.setOnClickListener(new e2.a(2, easyModeWidgetSettingsView4));
                                                                    Switch r11 = easyModeWidgetSettingsView4.f4751l;
                                                                    if (r11 == null) {
                                                                        k.Z("darkSwitch");
                                                                        throw null;
                                                                    }
                                                                    EasyModeWidgetDataSource easyModeWidgetDataSource2 = easyModeWidgetSettingsView4.f4754o;
                                                                    if (easyModeWidgetDataSource2 == null) {
                                                                        k.Z("dataSource");
                                                                        throw null;
                                                                    }
                                                                    r11.setChecked(easyModeWidgetDataSource2.getDarkModeMatch().getValue().booleanValue());
                                                                    EasyModeWidgetSettingsView easyModeWidgetSettingsView5 = this.f4744i;
                                                                    if (easyModeWidgetSettingsView5 == null) {
                                                                        k.Z("mSettingsView");
                                                                        throw null;
                                                                    }
                                                                    easyModeWidgetSettingsView5.d();
                                                                    ((ImageButton) gVar.f11187j).setOnClickListener(new e2.a(1, this));
                                                                    return;
                                                                }
                                                            }
                                                            throw new NullPointerException("Missing required view with ID: ".concat(viewK2.getResources().getResourceName(i12)));
                                                        }
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                throw new NullPointerException("Missing required view with ID: ".concat(viewK.getResources().getResourceName(i11)));
            }
            i6 = i10;
        }
        throw new NullPointerException("Missing required view with ID: ".concat(viewInflate.getResources().getResourceName(i6)));
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onPause() {
        super.onPause();
        getOnBackInvokedDispatcher().unregisterOnBackInvokedCallback(this);
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onResume() {
        super.onResume();
        getOnBackInvokedDispatcher().registerOnBackInvokedCallback(0, this);
    }

    @Override // androidx.appcompat.app.a, androidx.fragment.app.d0, android.app.Activity
    public final void onStop() {
        super.onStop();
        EasyModeWidgetSettingsView easyModeWidgetSettingsView = this.f4744i;
        if (easyModeWidgetSettingsView != null) {
            easyModeWidgetSettingsView.c();
        } else {
            k.Z("mSettingsView");
            throw null;
        }
    }
}
