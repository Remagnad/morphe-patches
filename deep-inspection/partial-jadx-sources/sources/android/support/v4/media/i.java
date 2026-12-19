package android.support.v4.media;

import android.content.ComponentName;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.IBinder;
import android.util.Log;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.OverScroller;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.fragment.app.u1;
import androidx.fragment.app.x0;
import com.google.android.material.appbar.AppBarLayout;
import f.u0;
import java.util.List;
import java.util.concurrent.Callable;
import y0.k0;

/* JADX INFO: loaded from: classes.dex */
public final class i implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f575e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f576h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Object f577i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Object f578j;

    public /* synthetic */ i(Object obj, Object obj2, int i6, Object obj3) {
        this.f575e = i6;
        this.f578j = obj;
        this.f576h = obj2;
        this.f577i = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() {
        f6.g gVar;
        OverScroller overScroller;
        int i6 = this.f575e;
        int i10 = 2;
        Object objCall = null;
        Object obj = this.f578j;
        Object obj2 = this.f576h;
        Object obj3 = this.f577i;
        switch (i6) {
            case 0:
                if (!r.f593b) {
                    ((k) obj).a("onServiceConnected");
                    throw null;
                }
                Log.d("MediaBrowserCompat", "MediaServiceConnection.onServiceConnected name=" + ((ComponentName) obj2) + " binder=" + ((IBinder) obj3));
                e.w(((k) obj).f583b);
                throw null;
            case 1:
                Typeface typeface = (Typeface) obj3;
                gi.k kVar = (gi.k) ((u0) obj2).f10108h;
                if (kVar != null) {
                    kVar.K(typeface);
                    return;
                }
                return;
            case 2:
                ((x0.a) obj2).accept(obj3);
                return;
            case 3:
                try {
                    objCall = ((Callable) obj2).call();
                    break;
                } catch (Exception unused) {
                }
                ((Handler) obj).post(new i(this, (x0.a) obj3, i10, objCall));
                return;
            case 4:
                List list = (List) obj2;
                u1 u1Var = (u1) obj3;
                if (list.contains(u1Var)) {
                    list.remove(u1Var);
                    ((androidx.fragment.app.m) obj).getClass();
                    androidx.fragment.app.m.j(u1Var);
                    return;
                }
                return;
            case 5:
                ((androidx.fragment.app.l) obj2).a();
                if (x0.I(2)) {
                    Log.v("FragmentManager", "Transition for operation " + ((u1) obj3) + "has completed");
                    return;
                }
                return;
            case 6:
                View view = (View) obj3;
                if (view == null || (overScroller = (gVar = (f6.g) obj).f10347d) == null) {
                    return;
                }
                if (overScroller.computeScrollOffset()) {
                    gVar.y((CoordinatorLayout) obj2, view, gVar.f10347d.getCurrY());
                    k0.m(view, this);
                    return;
                }
                OverScroller overScroller2 = ((AppBarLayout.BaseBehavior) gVar).f10347d;
                if (overScroller2 != null) {
                    overScroller2.forceFinished(true);
                    return;
                }
                return;
            default:
                ((g6.a) obj).f((View) obj2, (FrameLayout) obj3);
                return;
        }
    }
}
