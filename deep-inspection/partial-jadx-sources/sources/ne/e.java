package ne;

import android.view.View;
import androidx.dynamicanimation.animation.o;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends o {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f18185a = 1;

    public e() {
        super("SwipeAnimatorTransYProperty");
    }

    @Override // androidx.dynamicanimation.animation.o
    public final float getValue(Object obj) {
        switch (this.f18185a) {
            case 0:
                return ((f) obj).f18188b;
            default:
                View view = (View) obj;
                k.m(view, "view");
                return view.getTranslationY();
        }
    }

    @Override // androidx.dynamicanimation.animation.o
    public final void setValue(Object obj, float f10) {
        switch (this.f18185a) {
            case 0:
                ((f) obj).f18188b = (int) f10;
                break;
            default:
                View view = (View) obj;
                k.m(view, "view");
                view.setTranslationY(f10);
                view.invalidate();
                break;
        }
    }

    public e(int i6) {
        super("splineOverScrollerSpring");
    }
}
