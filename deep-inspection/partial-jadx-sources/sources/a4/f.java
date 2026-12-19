package a4;

import android.content.Context;
import com.airbnb.lottie.LottieAnimationView;
import com.android.systemui.plugins.omni.MainThreadInitializedObject;
import java.io.InputStream;
import java.util.HashMap;
import java.util.concurrent.Callable;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements Callable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f61a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f62b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f63c;

    public /* synthetic */ f(int i6, Object obj, Object obj2) {
        this.f61a = i6;
        this.f63c = obj;
        this.f62b = obj2;
    }

    @Override // java.util.concurrent.Callable
    public final Object call() {
        int i6 = this.f61a;
        Object obj = this.f62b;
        Object obj2 = this.f63c;
        switch (i6) {
            case 0:
                LottieAnimationView lottieAnimationView = (LottieAnimationView) obj2;
                String str = (String) obj;
                if (!lottieAnimationView.f4733s) {
                    return o.b(lottieAnimationView.getContext(), str, null);
                }
                Context context = lottieAnimationView.getContext();
                HashMap map = o.f111a;
                return o.b(context, str, "asset_" + str);
            case 1:
                return o.c((InputStream) obj2, (String) obj);
            default:
                return ((MainThreadInitializedObject) obj2).lambda$get$0((Context) obj);
        }
    }
}
