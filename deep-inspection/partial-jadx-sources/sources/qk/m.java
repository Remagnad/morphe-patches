package qk;

import android.view.View;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.view.animation.PathInterpolator;
import com.sec.android.app.launcher.R;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements Animation.AnimationListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f21013a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ List f21014b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ n f21015c;

    public m(b bVar, n nVar, List list) {
        this.f21013a = bVar;
        this.f21014b = list;
        this.f21015c = nVar;
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationEnd(Animation animation) {
        gi.k.m(animation, "animation");
        this.f21013a.j(this.f21014b);
        n nVar = this.f21015c;
        Animation animationLoadAnimation = AnimationUtils.loadAnimation(nVar.getContext(), R.anim.from_recent_fade_in_anim);
        animationLoadAnimation.setInterpolator(new PathInterpolator(0.17f, 0.17f, 0.4f, 1.0f));
        View rootView = nVar.getRootView();
        if (rootView != null) {
            rootView.startAnimation(animationLoadAnimation);
        }
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationRepeat(Animation animation) {
        gi.k.m(animation, "animation");
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationStart(Animation animation) {
        gi.k.m(animation, "animation");
    }
}
