package n1;

import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import androidx.fragment.app.Fragment;
import androidx.fragment.app.x0;
import gi.k;
import java.util.Set;
import nm.m;

/* JADX INFO: loaded from: classes.dex */
public abstract class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final b f18010a = b.f18007c;

    public static b a(Fragment fragment) {
        while (fragment != null) {
            if (fragment.isAdded()) {
                k.l(fragment.getParentFragmentManager(), "declaringFragment.parentFragmentManager");
            }
            fragment = fragment.getParentFragment();
        }
        return f18010a;
    }

    public static void b(b bVar, j jVar) {
        Fragment fragment = jVar.f18011e;
        String name = fragment.getClass().getName();
        a aVar = a.PENALTY_LOG;
        Set set = bVar.f18008a;
        if (set.contains(aVar)) {
            Log.d("FragmentStrictMode", "Policy violation in ".concat(name), jVar);
        }
        if (set.contains(a.PENALTY_DEATH)) {
            f.e eVar = new f.e(6, name, jVar);
            if (!fragment.isAdded()) {
                eVar.run();
                return;
            }
            Handler handler = fragment.getParentFragmentManager().f2270v.f2126i;
            k.l(handler, "fragment.parentFragmentManager.host.handler");
            if (k.d(handler.getLooper(), Looper.myLooper())) {
                eVar.run();
            } else {
                handler.post(eVar);
            }
        }
    }

    public static void c(j jVar) {
        if (x0.I(3)) {
            Log.d("FragmentManager", "StrictMode violation in ".concat(jVar.f18011e.getClass().getName()), jVar);
        }
    }

    public static final void d(Fragment fragment, String str) {
        k.m(fragment, "fragment");
        k.m(str, "previousFragmentId");
        d dVar = new d(fragment, str);
        c(dVar);
        b bVarA = a(fragment);
        if (bVarA.f18008a.contains(a.DETECT_FRAGMENT_REUSE) && e(bVarA, fragment.getClass(), d.class)) {
            b(bVarA, dVar);
        }
    }

    public static boolean e(b bVar, Class cls, Class cls2) {
        Set set = (Set) bVar.f18009b.get(cls.getName());
        if (set == null) {
            return true;
        }
        if (k.d(cls2.getSuperclass(), j.class) || !m.D0(set, cls2.getSuperclass())) {
            return !set.contains(cls2);
        }
        return false;
    }
}
