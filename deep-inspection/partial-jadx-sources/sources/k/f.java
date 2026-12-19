package k;

import android.view.View;
import android.view.ViewTreeObserver;
import android.view.accessibility.AccessibilityManager;
import androidx.preference.PreferenceFragment;
import androidx.preference.PreferenceFragmentCompat;
import com.honeyspace.common.log.LogTagBuildersKt;
import java.util.WeakHashMap;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class f implements View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15900e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f15901h;

    public /* synthetic */ f(int i6, Object obj) {
        this.f15900e = i6;
        this.f15901h = obj;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
        AccessibilityManager accessibilityManager;
        int i6 = this.f15900e;
        Object obj = this.f15901h;
        switch (i6) {
            case 0:
            case 1:
            case 2:
            case 3:
                break;
            case 4:
                a7.l lVar = (a7.l) obj;
                int i10 = a7.l.A;
                if (lVar.f203y != null && (accessibilityManager = lVar.f202x) != null) {
                    WeakHashMap weakHashMap = y0.f25901a;
                    if (n0.b(lVar)) {
                        z0.c.a(accessibilityManager, lVar.f203y);
                    }
                    break;
                }
                break;
            default:
                gi.k.m(view, "v");
                qd.h hVar = (qd.h) obj;
                LogTagBuildersKt.info(hVar, "onViewAttachedToWindow");
                hVar.d(view);
                break;
        }
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        AccessibilityManager accessibilityManager;
        int i6 = this.f15900e;
        Object obj = this.f15901h;
        switch (i6) {
            case 0:
                android.support.v4.media.e.w(obj);
                throw null;
            case 1:
                e0 e0Var = (e0) obj;
                ViewTreeObserver viewTreeObserver = e0Var.f15898y;
                if (viewTreeObserver != null) {
                    if (!viewTreeObserver.isAlive()) {
                        e0Var.f15898y = view.getViewTreeObserver();
                    }
                    e0Var.f15898y.removeGlobalOnLayoutListener(e0Var.f15893s);
                }
                view.removeOnAttachStateChangeListener(this);
                return;
            case 2:
                PreferenceFragment preferenceFragment = (PreferenceFragment) obj;
                view.getViewTreeObserver().removeOnPreDrawListener(preferenceFragment.f3017q);
                view.removeOnAttachStateChangeListener(this);
                preferenceFragment.f3017q = null;
                return;
            case 3:
                PreferenceFragmentCompat preferenceFragmentCompat = (PreferenceFragmentCompat) obj;
                view.getViewTreeObserver().removeOnPreDrawListener(preferenceFragmentCompat.f3034r);
                view.removeOnAttachStateChangeListener(this);
                preferenceFragmentCompat.f3034r = null;
                return;
            case 4:
                a7.l lVar = (a7.l) obj;
                int i10 = a7.l.A;
                z0.d dVar = lVar.f203y;
                if (dVar == null || (accessibilityManager = lVar.f202x) == null) {
                    return;
                }
                z0.c.b(accessibilityManager, dVar);
                return;
            default:
                gi.k.m(view, "v");
                return;
        }
    }
}
