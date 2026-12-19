package androidx.appcompat.widget;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import android.widget.RatingBar;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class d0 extends RatingBar {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final c0 f1013e;

    public d0(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.ratingBarStyle);
        h4.a(getContext(), this);
        c0 c0Var = new c0(this);
        this.f1013e = c0Var;
        x2 x2VarM = x2.m(getContext(), attributeSet, c0.f987b, R.attr.ratingBarStyle);
        Drawable drawableF = x2VarM.f(0);
        if (drawableF != null) {
            if (drawableF instanceof AnimationDrawable) {
                AnimationDrawable animationDrawable = (AnimationDrawable) drawableF;
                int numberOfFrames = animationDrawable.getNumberOfFrames();
                AnimationDrawable animationDrawable2 = new AnimationDrawable();
                animationDrawable2.setOneShot(animationDrawable.isOneShot());
                for (int i6 = 0; i6 < numberOfFrames; i6++) {
                    Drawable drawableA = c0Var.a(animationDrawable.getFrame(i6), true);
                    drawableA.setLevel(10000);
                    animationDrawable2.addFrame(drawableA, animationDrawable.getDuration(i6));
                }
                animationDrawable2.setLevel(10000);
                drawableF = animationDrawable2;
            }
            setIndeterminateDrawable(drawableF);
        }
        Drawable drawableF2 = x2VarM.f(1);
        if (drawableF2 != null) {
            setProgressDrawable(c0Var.a(drawableF2, false));
        }
        x2VarM.n();
    }

    @Override // android.widget.RatingBar, android.widget.AbsSeekBar, android.widget.ProgressBar, android.view.View
    public final synchronized void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
        Bitmap bitmap = this.f1013e.f988a;
        if (bitmap != null) {
            setMeasuredDimension(View.resolveSizeAndState(bitmap.getWidth() * getNumStars(), i6, 0), getMeasuredHeight());
        }
    }
}
