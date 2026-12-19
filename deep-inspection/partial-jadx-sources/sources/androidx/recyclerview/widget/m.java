package androidx.recyclerview.widget;

import android.animation.ValueAnimator;
import android.graphics.drawable.Drawable;
import com.google.android.material.appbar.AppBarLayout;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class m implements ValueAnimator.AnimatorUpdateListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3291e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f3292h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f3293i;

    public /* synthetic */ m(int i6, Object obj, Object obj2) {
        this.f3291e = i6;
        this.f3293i = obj;
        this.f3292h = obj2;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        int i6 = this.f3291e;
        Object obj = this.f3292h;
        switch (i6) {
            case 0:
                ((RecyclerView) obj).invalidate();
                return;
            default:
                float fFloatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                ((w6.h) obj).j(fFloatValue);
                AppBarLayout appBarLayout = (AppBarLayout) this.f3293i;
                Drawable drawable = appBarLayout.f4957x;
                if (drawable instanceof w6.h) {
                    ((w6.h) drawable).j(fFloatValue);
                }
                Iterator it = appBarLayout.f4956v.iterator();
                if (it.hasNext()) {
                    android.support.v4.media.e.w(it.next());
                    throw null;
                }
                return;
        }
    }
}
