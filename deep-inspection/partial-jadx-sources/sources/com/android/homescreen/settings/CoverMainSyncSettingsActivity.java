package com.android.homescreen.settings;

import android.content.Context;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.appcompat.widget.AppCompatRadioButton;
import androidx.appcompat.widget.Toolbar;
import androidx.lifecycle.LifecycleOwnerKt;
import cl.i;
import com.airbnb.lottie.LottieAnimationView;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.AndroidEntryPoint;
import g1.y;
import gi.k;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import mm.j;
import q4.n;
import q4.o;
import q4.p;
import q4.t;
import q8.g;
import t5.f;
import w8.c0;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class CoverMainSyncSettingsActivity extends t implements View.OnClickListener, CompoundButton.OnCheckedChangeListener, LogTag {

    @Inject
    public DeviceStatusSource deviceStatusSource;

    @Inject
    public g honeySpaceComponentManager;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f4777m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public c0 f4778n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final j f4779o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final i f4780p;

    @Inject
    public SALogging saLogging;

    public CoverMainSyncSettingsActivity() {
        super(0);
        this.f4777m = "CoverMainSyncSettingsActivity";
        this.f4779o = k.G(new y(9, this));
        this.f4780p = new i();
    }

    public static void l(TextView textView) {
        Typeface typefaceCreate = Typeface.create(Typeface.create("sec", 0), HttpStatusCodes.STATUS_CODE_BAD_REQUEST, false);
        k.l(typefaceCreate, "create(Typeface.create(\"…face.NORMAL), 400, false)");
        textView.setTypeface(typefaceCreate);
    }

    public static void m(TextView textView) {
        Typeface typefaceCreate = Typeface.create(Typeface.create("sec", 0), ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP, false);
        k.l(typefaceCreate, "create(Typeface.create(\"…face.NORMAL), 600, false)");
        textView.setTypeface(typefaceCreate);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4777m;
    }

    public final void k(boolean z2, boolean z3) {
        if (!z3) {
            SALogging sALogging = this.saLogging;
            if (sALogging == null) {
                k.Z("saLogging");
                throw null;
            }
            SALogging.insertEventLog$default(sALogging, this, SALogging.Constants.Screen.SETTINGS_COVER_MIRRORING, z2 ? SALogging.Constants.Event.CLICK_COVER_MIRRORING_ON : SALogging.Constants.Event.CLICK_COVER_MIRRORING_OFF, 0L, null, null, 56, null);
        }
        c0 c0Var = this.f4778n;
        if (c0Var == null) {
            k.Z("binding");
            throw null;
        }
        ((AppCompatRadioButton) c0Var.f24820l).setChecked(z2);
        c0 c0Var2 = this.f4778n;
        if (c0Var2 == null) {
            k.Z("binding");
            throw null;
        }
        ((AppCompatRadioButton) c0Var2.f24817i).setChecked(!z2);
        Context applicationContext = getApplicationContext();
        k.l(applicationContext, "applicationContext");
        boolean z9 = (applicationContext.getResources().getConfiguration().uiMode & 48) == 32;
        a4.i iVar = a4.i.PLAY_OPTION;
        if (z9) {
            String str = z2 ? "cover_mirroring_settings_sync_on_dark.json" : "cover_mirroring_settings_sync_off_dark.json";
            c0 c0Var3 = this.f4778n;
            if (c0Var3 == null) {
                k.Z("binding");
                throw null;
            }
            LottieAnimationView lottieAnimationView = (LottieAnimationView) c0Var3.f24823o;
            lottieAnimationView.setAnimation(str);
            lottieAnimationView.f4734t.add(iVar);
            lottieAnimationView.f4728n.i();
        } else {
            String str2 = z2 ? "cover_mirroring_settings_sync_on_light.json" : "cover_mirroring_settings_sync_off_light.json";
            c0 c0Var4 = this.f4778n;
            if (c0Var4 == null) {
                k.Z("binding");
                throw null;
            }
            LottieAnimationView lottieAnimationView2 = (LottieAnimationView) c0Var4.f24823o;
            lottieAnimationView2.setAnimation(str2);
            lottieAnimationView2.f4734t.add(iVar);
            lottieAnimationView2.f4728n.i();
        }
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new p(this, z2, null), 3, null);
    }

    @Override // android.widget.CompoundButton.OnCheckedChangeListener
    public final void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
        int color = getColor(z2 ? R.color.cover_sync_setting_selected_button_color : R.color.cover_sync_setting_unselected_button_color);
        Integer numValueOf = compoundButton != null ? Integer.valueOf(compoundButton.getId()) : null;
        if (numValueOf != null && numValueOf.intValue() == R.id.cover_main_sync_on_radio) {
            c0 c0Var = this.f4778n;
            if (c0Var == null) {
                k.Z("binding");
                throw null;
            }
            ((TextView) c0Var.f24821m).setTextColor(color);
            c0 c0Var2 = this.f4778n;
            if (c0Var2 == null) {
                k.Z("binding");
                throw null;
            }
            TextView textView = (TextView) c0Var2.f24818j;
            k.l(textView, "binding.coverMainSyncOffText");
            m(textView);
            c0 c0Var3 = this.f4778n;
            if (c0Var3 == null) {
                k.Z("binding");
                throw null;
            }
            TextView textView2 = (TextView) c0Var3.f24821m;
            k.l(textView2, "binding.coverMainSyncOnText");
            l(textView2);
            return;
        }
        if (numValueOf != null && numValueOf.intValue() == R.id.cover_main_sync_off_radio) {
            c0 c0Var4 = this.f4778n;
            if (c0Var4 == null) {
                k.Z("binding");
                throw null;
            }
            ((TextView) c0Var4.f24818j).setTextColor(color);
            c0 c0Var5 = this.f4778n;
            if (c0Var5 == null) {
                k.Z("binding");
                throw null;
            }
            TextView textView3 = (TextView) c0Var5.f24821m;
            k.l(textView3, "binding.coverMainSyncOnText");
            m(textView3);
            c0 c0Var6 = this.f4778n;
            if (c0Var6 == null) {
                k.Z("binding");
                throw null;
            }
            TextView textView4 = (TextView) c0Var6.f24818j;
            k.l(textView4, "binding.coverMainSyncOffText");
            l(textView4);
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Integer numValueOf = view != null ? Integer.valueOf(view.getId()) : null;
        if (numValueOf != null && numValueOf.intValue() == R.id.cover_main_sync_off_radio) {
            k(false, false);
            return;
        }
        if (numValueOf != null && numValueOf.intValue() == R.id.cover_main_sync_on_radio) {
            k(true, false);
        } else if (numValueOf != null && numValueOf.intValue() == R.id.cover_main_sync_apply_button) {
            BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new o(this, null), 3, null);
        }
    }

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        k.m(configuration, "newConfig");
        c0 c0Var = this.f4778n;
        if (c0Var == null) {
            k.Z("binding");
            throw null;
        }
        ScrollView scrollView = (ScrollView) c0Var.f24825q;
        k.l(scrollView, "binding.coverMainSyncView");
        this.f4780p.getClass();
        i.a(this, scrollView);
        super.onConfigurationChanged(configuration);
    }

    @Override // q4.i, androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        View viewInflate = getLayoutInflater().inflate(R.layout.cover_main_sync_settings_layout, (ViewGroup) null, false);
        int i6 = R.id.blackView;
        LinearLayout linearLayout = (LinearLayout) f.k(R.id.blackView, viewInflate);
        if (linearLayout != null) {
            i6 = R.id.cover_main_sync_apply_button;
            AppCompatButton appCompatButton = (AppCompatButton) f.k(R.id.cover_main_sync_apply_button, viewInflate);
            if (appCompatButton != null) {
                i6 = R.id.cover_main_sync_content;
                LinearLayout linearLayout2 = (LinearLayout) f.k(R.id.cover_main_sync_content, viewInflate);
                if (linearLayout2 != null) {
                    i6 = R.id.cover_main_sync_help_last_backup;
                    TextView textView = (TextView) f.k(R.id.cover_main_sync_help_last_backup, viewInflate);
                    if (textView != null) {
                        i6 = R.id.cover_main_sync_help_text;
                        TextView textView2 = (TextView) f.k(R.id.cover_main_sync_help_text, viewInflate);
                        if (textView2 != null) {
                            i6 = R.id.cover_main_sync_help_text_layout;
                            LinearLayout linearLayout3 = (LinearLayout) f.k(R.id.cover_main_sync_help_text_layout, viewInflate);
                            if (linearLayout3 != null) {
                                i6 = R.id.cover_main_sync_off;
                                LinearLayout linearLayout4 = (LinearLayout) f.k(R.id.cover_main_sync_off, viewInflate);
                                if (linearLayout4 != null) {
                                    i6 = R.id.cover_main_sync_off_radio;
                                    AppCompatRadioButton appCompatRadioButton = (AppCompatRadioButton) f.k(R.id.cover_main_sync_off_radio, viewInflate);
                                    if (appCompatRadioButton != null) {
                                        i6 = R.id.cover_main_sync_off_text;
                                        TextView textView3 = (TextView) f.k(R.id.cover_main_sync_off_text, viewInflate);
                                        if (textView3 != null) {
                                            i6 = R.id.cover_main_sync_on;
                                            LinearLayout linearLayout5 = (LinearLayout) f.k(R.id.cover_main_sync_on, viewInflate);
                                            if (linearLayout5 != null) {
                                                i6 = R.id.cover_main_sync_on_radio;
                                                AppCompatRadioButton appCompatRadioButton2 = (AppCompatRadioButton) f.k(R.id.cover_main_sync_on_radio, viewInflate);
                                                if (appCompatRadioButton2 != null) {
                                                    i6 = R.id.cover_main_sync_on_text;
                                                    TextView textView4 = (TextView) f.k(R.id.cover_main_sync_on_text, viewInflate);
                                                    if (textView4 != null) {
                                                        i6 = R.id.cover_main_sync_preview;
                                                        LinearLayout linearLayout6 = (LinearLayout) f.k(R.id.cover_main_sync_preview, viewInflate);
                                                        if (linearLayout6 != null) {
                                                            i6 = R.id.cover_main_sync_preview_animation;
                                                            LottieAnimationView lottieAnimationView = (LottieAnimationView) f.k(R.id.cover_main_sync_preview_animation, viewInflate);
                                                            if (lottieAnimationView != null) {
                                                                i6 = R.id.cover_main_sync_toolbar;
                                                                Toolbar toolbar = (Toolbar) f.k(R.id.cover_main_sync_toolbar, viewInflate);
                                                                if (toolbar != null) {
                                                                    i6 = R.id.cover_main_sync_view;
                                                                    ScrollView scrollView = (ScrollView) f.k(R.id.cover_main_sync_view, viewInflate);
                                                                    if (scrollView != null) {
                                                                        this.f4778n = new c0((LinearLayout) viewInflate, linearLayout, appCompatButton, linearLayout2, textView, textView2, linearLayout3, linearLayout4, appCompatRadioButton, textView3, linearLayout5, appCompatRadioButton2, textView4, linearLayout6, lottieAnimationView, toolbar, scrollView);
                                                                        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new n(this, null), 3, null);
                                                                        c0 c0Var = this.f4778n;
                                                                        if (c0Var == null) {
                                                                            k.Z("binding");
                                                                            throw null;
                                                                        }
                                                                        ((AppCompatRadioButton) c0Var.f24820l).setOnClickListener(this);
                                                                        c0 c0Var2 = this.f4778n;
                                                                        if (c0Var2 == null) {
                                                                            k.Z("binding");
                                                                            throw null;
                                                                        }
                                                                        ((AppCompatRadioButton) c0Var2.f24817i).setOnClickListener(this);
                                                                        c0 c0Var3 = this.f4778n;
                                                                        if (c0Var3 == null) {
                                                                            k.Z("binding");
                                                                            throw null;
                                                                        }
                                                                        ((AppCompatRadioButton) c0Var3.f24820l).setOnCheckedChangeListener(this);
                                                                        c0 c0Var4 = this.f4778n;
                                                                        if (c0Var4 == null) {
                                                                            k.Z("binding");
                                                                            throw null;
                                                                        }
                                                                        ((AppCompatRadioButton) c0Var4.f24817i).setOnCheckedChangeListener(this);
                                                                        c0 c0Var5 = this.f4778n;
                                                                        if (c0Var5 == null) {
                                                                            k.Z("binding");
                                                                            throw null;
                                                                        }
                                                                        ((AppCompatButton) c0Var5.f24811c).setOnClickListener(this);
                                                                        c0 c0Var6 = this.f4778n;
                                                                        if (c0Var6 == null) {
                                                                            k.Z("binding");
                                                                            throw null;
                                                                        }
                                                                        ScrollView scrollView2 = (ScrollView) c0Var6.f24825q;
                                                                        k.l(scrollView2, "binding.coverMainSyncView");
                                                                        this.f4780p.getClass();
                                                                        i.a(this, scrollView2);
                                                                        c0 c0Var7 = this.f4778n;
                                                                        if (c0Var7 != null) {
                                                                            setContentView((LinearLayout) c0Var7.f24809a);
                                                                            return;
                                                                        } else {
                                                                            k.Z("binding");
                                                                            throw null;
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
                            }
                        }
                    }
                }
            }
        }
        throw new NullPointerException("Missing required view with ID: ".concat(viewInflate.getResources().getResourceName(i6)));
    }
}
