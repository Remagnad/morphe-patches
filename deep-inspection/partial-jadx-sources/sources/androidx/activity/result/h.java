package androidx.activity.result;

import android.content.Intent;
import android.os.Bundle;
import android.util.Log;
import androidx.fragment.app.n0;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleEventObserver;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.transition.data.AppTransitionParams;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Random;

/* JADX INFO: loaded from: classes.dex */
public abstract class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Random f682a = new Random();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f683b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f684c = new HashMap();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final HashMap f685d = new HashMap();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f686e = new ArrayList();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final transient HashMap f687f = new HashMap();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final HashMap f688g = new HashMap();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Bundle f689h = new Bundle();

    public final boolean a(int i6, int i10, Intent intent) {
        b bVar;
        String str = (String) this.f683b.get(Integer.valueOf(i6));
        if (str == null) {
            return false;
        }
        f fVar = (f) this.f687f.get(str);
        if (fVar == null || (bVar = fVar.f678a) == null || !this.f686e.contains(str)) {
            this.f688g.remove(str);
            this.f689h.putParcelable(str, new a(intent, i10));
            return true;
        }
        bVar.b(fVar.f679b.c(intent, i10));
        this.f686e.remove(str);
        return true;
    }

    public abstract void b(int i6, c.a aVar, Object obj);

    public final e c(final String str, LifecycleOwner lifecycleOwner, final c.a aVar, final b bVar) {
        Lifecycle lifecycle = lifecycleOwner.getLifecycle();
        if (lifecycle.getCurrentState().isAtLeast(Lifecycle.State.STARTED)) {
            throw new IllegalStateException("LifecycleOwner " + lifecycleOwner + " is attempting to register while current state is " + lifecycle.getCurrentState() + ". LifecycleOwners must call register before they are STARTED.");
        }
        e(str);
        HashMap map = this.f685d;
        g gVar = (g) map.get(str);
        if (gVar == null) {
            gVar = new g(lifecycle);
        }
        LifecycleEventObserver lifecycleEventObserver = new LifecycleEventObserver() { // from class: androidx.activity.result.ActivityResultRegistry$1
            @Override // androidx.lifecycle.LifecycleEventObserver
            public final void onStateChanged(LifecycleOwner lifecycleOwner2, Lifecycle.Event event) {
                boolean zEquals = Lifecycle.Event.ON_START.equals(event);
                String str2 = str;
                h hVar = this.f671j;
                if (!zEquals) {
                    if (Lifecycle.Event.ON_STOP.equals(event)) {
                        hVar.f687f.remove(str2);
                        return;
                    } else {
                        if (Lifecycle.Event.ON_DESTROY.equals(event)) {
                            hVar.f(str2);
                            return;
                        }
                        return;
                    }
                }
                HashMap map2 = hVar.f687f;
                c.a aVar2 = aVar;
                b bVar2 = bVar;
                map2.put(str2, new f(aVar2, bVar2));
                HashMap map3 = hVar.f688g;
                if (map3.containsKey(str2)) {
                    Object obj = map3.get(str2);
                    map3.remove(str2);
                    bVar2.b(obj);
                }
                Bundle bundle = hVar.f689h;
                a aVar3 = (a) bundle.getParcelable(str2);
                if (aVar3 != null) {
                    bundle.remove(str2);
                    bVar2.b(aVar2.c(aVar3.f673h, aVar3.f672e));
                }
            }
        };
        gVar.f680a.addObserver(lifecycleEventObserver);
        gVar.f681b.add(lifecycleEventObserver);
        map.put(str, gVar);
        return new e(this, str, aVar, 0);
    }

    public final e d(String str, c.a aVar, n0 n0Var) {
        e(str);
        this.f687f.put(str, new f(aVar, n0Var));
        HashMap map = this.f688g;
        if (map.containsKey(str)) {
            Object obj = map.get(str);
            map.remove(str);
            n0Var.b(obj);
        }
        Bundle bundle = this.f689h;
        a aVar2 = (a) bundle.getParcelable(str);
        if (aVar2 != null) {
            bundle.remove(str);
            n0Var.b(aVar.c(aVar2.f673h, aVar2.f672e));
        }
        return new e(this, str, aVar, 1);
    }

    public final void e(String str) {
        HashMap map = this.f684c;
        if (((Integer) map.get(str)) != null) {
            return;
        }
        int iNextInt = this.f682a.nextInt(2147418112);
        while (true) {
            int i6 = iNextInt + AppTransitionParams.TransitionParams.FLAG_WIDGET;
            HashMap map2 = this.f683b;
            if (!map2.containsKey(Integer.valueOf(i6))) {
                map2.put(Integer.valueOf(i6), str);
                map.put(str, Integer.valueOf(i6));
                return;
            }
            iNextInt = this.f682a.nextInt(2147418112);
        }
    }

    public final void f(String str) {
        Integer num;
        if (!this.f686e.contains(str) && (num = (Integer) this.f684c.remove(str)) != null) {
            this.f683b.remove(num);
        }
        this.f687f.remove(str);
        HashMap map = this.f688g;
        if (map.containsKey(str)) {
            StringBuilder sbT = android.support.v4.media.e.t("Dropping pending result for request ", str, ": ");
            sbT.append(map.get(str));
            Log.w("ActivityResultRegistry", sbT.toString());
            map.remove(str);
        }
        Bundle bundle = this.f689h;
        if (bundle.containsKey(str)) {
            StringBuilder sbT2 = android.support.v4.media.e.t("Dropping pending result for request ", str, ": ");
            sbT2.append(bundle.getParcelable(str));
            Log.w("ActivityResultRegistry", sbT2.toString());
            bundle.remove(str);
        }
        HashMap map2 = this.f685d;
        g gVar = (g) map2.get(str);
        if (gVar != null) {
            ArrayList arrayList = gVar.f681b;
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                gVar.f680a.removeObserver((LifecycleEventObserver) it.next());
            }
            arrayList.clear();
            map2.remove(str);
        }
    }
}
