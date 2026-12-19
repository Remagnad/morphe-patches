package androidx.appcompat.widget;

import android.graphics.drawable.Animatable2;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class q3 extends Animatable2.AnimationCallback {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WeakReference f1250a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Handler f1251b = new Handler(Looper.getMainLooper());

    public q3(SeslProgressBar seslProgressBar) {
        this.f1250a = new WeakReference(seslProgressBar);
    }

    @Override // android.graphics.drawable.Animatable2.AnimationCallback
    public final void onAnimationEnd(Drawable drawable) {
        this.f1251b.post(new androidx.activity.e(5, this));
    }
}
