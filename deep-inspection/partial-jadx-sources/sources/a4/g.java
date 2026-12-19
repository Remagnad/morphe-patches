package a4;

import com.airbnb.lottie.LottieAnimationView;

/* JADX INFO: loaded from: classes.dex */
public final class g implements z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ LottieAnimationView f65a;

    public g(LottieAnimationView lottieAnimationView) {
        this.f65a = lottieAnimationView;
    }

    @Override // a4.z
    public final void onResult(Object obj) {
        Throwable th2 = (Throwable) obj;
        LottieAnimationView lottieAnimationView = this.f65a;
        int i6 = lottieAnimationView.f4727m;
        if (i6 != 0) {
            lottieAnimationView.setImageResource(i6);
        }
        z zVar = lottieAnimationView.f4726l;
        if (zVar == null) {
            zVar = LottieAnimationView.f4723x;
        }
        zVar.onResult(th2);
    }
}
