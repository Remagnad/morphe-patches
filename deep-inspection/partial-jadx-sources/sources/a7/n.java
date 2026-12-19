package a7;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatTextView;

/* JADX INFO: loaded from: classes.dex */
public final class n extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f209e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TextView f210h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f211i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ TextView f212j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ o f213k;

    public n(o oVar, int i6, TextView textView, int i10, TextView textView2) {
        this.f213k = oVar;
        this.f209e = i6;
        this.f210h = textView;
        this.f211i = i10;
        this.f212j = textView2;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        AppCompatTextView appCompatTextView;
        int i6 = this.f209e;
        o oVar = this.f213k;
        oVar.f221h = i6;
        oVar.f219f = null;
        TextView textView = this.f210h;
        if (textView != null) {
            textView.setVisibility(4);
            if (this.f211i == 1 && (appCompatTextView = oVar.f225l) != null) {
                appCompatTextView.setText((CharSequence) null);
            }
        }
        TextView textView2 = this.f212j;
        if (textView2 != null) {
            textView2.setTranslationY(0.0f);
            textView2.setAlpha(1.0f);
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        TextView textView = this.f212j;
        if (textView != null) {
            textView.setVisibility(0);
        }
    }
}
