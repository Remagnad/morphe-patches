package jl;

import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.databinding.ViewDataBinding;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends ViewDataBinding {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final /* synthetic */ int f15707t = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final TextView f15708e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final TextView f15709h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Button f15710i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final LinearLayout f15711j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final LinearLayout f15712k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final TextView f15713l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final View f15714m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final View f15715n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final View f15716o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ProgressBar f15717p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final AppCompatButton f15718q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final AppCompatButton f15719r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Boolean f15720s;

    public a(Object obj, View view, TextView textView, TextView textView2, Button button, LinearLayout linearLayout, LinearLayout linearLayout2, TextView textView3, View view2, View view3, View view4, ProgressBar progressBar, AppCompatButton appCompatButton, AppCompatButton appCompatButton2) {
        super(obj, view, 0);
        this.f15708e = textView;
        this.f15709h = textView2;
        this.f15710i = button;
        this.f15711j = linearLayout;
        this.f15712k = linearLayout2;
        this.f15713l = textView3;
        this.f15714m = view2;
        this.f15715n = view3;
        this.f15716o = view4;
        this.f15717p = progressBar;
        this.f15718q = appCompatButton;
        this.f15719r = appCompatButton2;
    }

    public abstract void c(Boolean bool);
}
