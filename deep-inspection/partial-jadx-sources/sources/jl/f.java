package jl;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.appcompat.widget.AppCompatRadioButton;
import androidx.appcompat.widget.Toolbar;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinearLayout f15730a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AppCompatButton f15731b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final View f15732c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Toolbar f15733d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final View f15734e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final LinearLayout f15735f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final View f15736g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ScrollView f15737h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinearLayout f15738i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LinearLayout f15739j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final AppCompatRadioButton f15740k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final TextView f15741l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final LinearLayout f15742m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final LinearLayout f15743n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final LinearLayout f15744o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final TextView f15745p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final LinearLayout f15746q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final AppCompatRadioButton f15747r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ImageView f15748s;

    public f(LinearLayout linearLayout, AppCompatButton appCompatButton, View view, Toolbar toolbar, View view2, LinearLayout linearLayout2, View view3, ScrollView scrollView, LinearLayout linearLayout3, LinearLayout linearLayout4, AppCompatRadioButton appCompatRadioButton, TextView textView, LinearLayout linearLayout5, LinearLayout linearLayout6, LinearLayout linearLayout7, TextView textView2, LinearLayout linearLayout8, AppCompatRadioButton appCompatRadioButton2, ImageView imageView) {
        this.f15730a = linearLayout;
        this.f15731b = appCompatButton;
        this.f15732c = view;
        this.f15733d = toolbar;
        this.f15734e = view2;
        this.f15735f = linearLayout2;
        this.f15736g = view3;
        this.f15737h = scrollView;
        this.f15738i = linearLayout3;
        this.f15739j = linearLayout4;
        this.f15740k = appCompatRadioButton;
        this.f15741l = textView;
        this.f15742m = linearLayout5;
        this.f15743n = linearLayout6;
        this.f15744o = linearLayout7;
        this.f15745p = textView2;
        this.f15746q = linearLayout8;
        this.f15747r = appCompatRadioButton2;
        this.f15748s = imageView;
    }

    public static f a(LayoutInflater layoutInflater) {
        View viewInflate = layoutInflater.inflate(R.layout.settings_home_mode_activity, (ViewGroup) null, false);
        int i6 = R.id.blackView;
        if (((LinearLayout) t5.f.k(R.id.blackView, viewInflate)) != null) {
            i6 = R.id.home_mode_apply_button;
            AppCompatButton appCompatButton = (AppCompatButton) t5.f.k(R.id.home_mode_apply_button, viewInflate);
            if (appCompatButton != null) {
                i6 = R.id.home_mode_apply_button_gap;
                View viewK = t5.f.k(R.id.home_mode_apply_button_gap, viewInflate);
                if (viewK != null) {
                    i6 = R.id.home_mode_change_toolbar;
                    Toolbar toolbar = (Toolbar) t5.f.k(R.id.home_mode_change_toolbar, viewInflate);
                    if (toolbar != null) {
                        View viewK2 = t5.f.k(R.id.home_mode_help_text_gap, viewInflate);
                        i6 = R.id.home_screen_mode;
                        LinearLayout linearLayout = (LinearLayout) t5.f.k(R.id.home_screen_mode, viewInflate);
                        if (linearLayout != null) {
                            i6 = R.id.home_screen_mode_gap;
                            View viewK3 = t5.f.k(R.id.home_screen_mode_gap, viewInflate);
                            if (viewK3 != null) {
                                i6 = R.id.home_screen_mode_view;
                                ScrollView scrollView = (ScrollView) t5.f.k(R.id.home_screen_mode_view, viewInflate);
                                if (scrollView != null) {
                                    i6 = R.id.home_screen_preview;
                                    LinearLayout linearLayout2 = (LinearLayout) t5.f.k(R.id.home_screen_preview, viewInflate);
                                    if (linearLayout2 != null) {
                                        i6 = R.id.mode_apps;
                                        LinearLayout linearLayout3 = (LinearLayout) t5.f.k(R.id.mode_apps, viewInflate);
                                        if (linearLayout3 != null) {
                                            i6 = R.id.mode_apps_radio;
                                            AppCompatRadioButton appCompatRadioButton = (AppCompatRadioButton) t5.f.k(R.id.mode_apps_radio, viewInflate);
                                            if (appCompatRadioButton != null) {
                                                i6 = R.id.mode_help_text;
                                                TextView textView = (TextView) t5.f.k(R.id.mode_help_text, viewInflate);
                                                if (textView != null) {
                                                    i6 = R.id.mode_help_text_layout;
                                                    LinearLayout linearLayout4 = (LinearLayout) t5.f.k(R.id.mode_help_text_layout, viewInflate);
                                                    if (linearLayout4 != null) {
                                                        LinearLayout linearLayout5 = (LinearLayout) t5.f.k(R.id.mode_help_text_layout_container, viewInflate);
                                                        LinearLayout linearLayout6 = (LinearLayout) t5.f.k(R.id.mode_help_text_layout_tablet, viewInflate);
                                                        TextView textView2 = (TextView) t5.f.k(R.id.mode_help_text_tablet, viewInflate);
                                                        i6 = R.id.mode_home_only;
                                                        LinearLayout linearLayout7 = (LinearLayout) t5.f.k(R.id.mode_home_only, viewInflate);
                                                        if (linearLayout7 != null) {
                                                            i6 = R.id.mode_home_only_radio;
                                                            AppCompatRadioButton appCompatRadioButton2 = (AppCompatRadioButton) t5.f.k(R.id.mode_home_only_radio, viewInflate);
                                                            if (appCompatRadioButton2 != null) {
                                                                i6 = R.id.mode_preview_image;
                                                                ImageView imageView = (ImageView) t5.f.k(R.id.mode_preview_image, viewInflate);
                                                                if (imageView != null) {
                                                                    return new f((LinearLayout) viewInflate, appCompatButton, viewK, toolbar, viewK2, linearLayout, viewK3, scrollView, linearLayout2, linearLayout3, appCompatRadioButton, textView, linearLayout4, linearLayout5, linearLayout6, textView2, linearLayout7, appCompatRadioButton2, imageView);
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
