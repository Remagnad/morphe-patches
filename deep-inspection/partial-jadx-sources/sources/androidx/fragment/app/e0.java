package androidx.fragment.app;

import android.animation.Animator;
import android.view.animation.Animation;

/* JADX INFO: loaded from: classes.dex */
public final class e0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Animation f2084a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Animator f2085b;

    public e0(Animation animation) {
        this.f2084a = animation;
        this.f2085b = null;
    }

    public e0(Animator animator) {
        this.f2084a = null;
        this.f2085b = animator;
    }
}
