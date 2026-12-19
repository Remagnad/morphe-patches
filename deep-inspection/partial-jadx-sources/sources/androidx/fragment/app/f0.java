package androidx.fragment.app;

import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationSet;
import android.view.animation.Transformation;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends AnimationSet implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ViewGroup f2091e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final View f2092h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f2093i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f2094j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f2095k;

    public f0(Animation animation, ViewGroup viewGroup, View view) {
        super(false);
        this.f2095k = true;
        this.f2091e = viewGroup;
        this.f2092h = view;
        addAnimation(animation);
        viewGroup.post(this);
    }

    @Override // android.view.animation.AnimationSet, android.view.animation.Animation
    public final boolean getTransformation(long j10, Transformation transformation) {
        this.f2095k = true;
        if (this.f2093i) {
            return !this.f2094j;
        }
        if (!super.getTransformation(j10, transformation)) {
            this.f2093i = true;
            y0.y.a(this.f2091e, this);
        }
        return true;
    }

    @Override // java.lang.Runnable
    public final void run() {
        boolean z2 = this.f2093i;
        ViewGroup viewGroup = this.f2091e;
        if (z2 || !this.f2095k) {
            viewGroup.endViewTransition(this.f2092h);
            this.f2094j = true;
        } else {
            this.f2095k = false;
            viewGroup.post(this);
        }
    }

    @Override // android.view.animation.Animation
    public final boolean getTransformation(long j10, Transformation transformation, float f10) {
        this.f2095k = true;
        if (this.f2093i) {
            return !this.f2094j;
        }
        if (!super.getTransformation(j10, transformation, f10)) {
            this.f2093i = true;
            y0.y.a(this.f2091e, this);
        }
        return true;
    }
}
