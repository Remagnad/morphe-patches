package androidx.fragment.app;

import android.util.Log;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class g1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f2104a = new ArrayList();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HashMap f2105b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final HashMap f2106c = new HashMap();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public b1 f2107d;

    public final void a(Fragment fragment) {
        if (this.f2104a.contains(fragment)) {
            throw new IllegalStateException("Fragment already added: " + fragment);
        }
        synchronized (this.f2104a) {
            this.f2104a.add(fragment);
        }
        fragment.mAdded = true;
    }

    public final Fragment b(String str) {
        f1 f1Var = (f1) this.f2105b.get(str);
        if (f1Var != null) {
            return f1Var.f2098c;
        }
        return null;
    }

    public final Fragment c(String str) {
        Fragment fragmentFindFragmentByWho;
        for (f1 f1Var : this.f2105b.values()) {
            if (f1Var != null && (fragmentFindFragmentByWho = f1Var.f2098c.findFragmentByWho(str)) != null) {
                return fragmentFindFragmentByWho;
            }
        }
        return null;
    }

    public final ArrayList d() {
        ArrayList arrayList = new ArrayList();
        for (f1 f1Var : this.f2105b.values()) {
            if (f1Var != null) {
                arrayList.add(f1Var);
            }
        }
        return arrayList;
    }

    public final ArrayList e() {
        ArrayList arrayList = new ArrayList();
        for (f1 f1Var : this.f2105b.values()) {
            if (f1Var != null) {
                arrayList.add(f1Var.f2098c);
            } else {
                arrayList.add(null);
            }
        }
        return arrayList;
    }

    public final List f() {
        ArrayList arrayList;
        if (this.f2104a.isEmpty()) {
            return Collections.emptyList();
        }
        synchronized (this.f2104a) {
            arrayList = new ArrayList(this.f2104a);
        }
        return arrayList;
    }

    public final void g(f1 f1Var) {
        Fragment fragment = f1Var.f2098c;
        String str = fragment.mWho;
        HashMap map = this.f2105b;
        if (map.get(str) != null) {
            return;
        }
        map.put(fragment.mWho, f1Var);
        Log.d("FragmentManager", this + " put " + fragment + " to Active Fragments, mActive size: " + map.size());
        if (fragment.mRetainInstanceChangedWhileDetached) {
            if (fragment.mRetainInstance) {
                this.f2107d.a(fragment);
            } else {
                this.f2107d.d(fragment);
            }
            fragment.mRetainInstanceChangedWhileDetached = false;
        }
        if (x0.I(2)) {
            Log.v("FragmentManager", "Added fragment to active set " + fragment);
        }
    }

    public final void h(f1 f1Var) {
        Fragment fragment = f1Var.f2098c;
        if (fragment.mRetainInstance) {
            this.f2107d.d(fragment);
        }
        HashMap map = this.f2105b;
        f1 f1Var2 = (f1) map.put(fragment.mWho, null);
        Log.d("FragmentManager", this + "put null to Active Fragments, mActive size: " + map.size() + ", fragment: " + fragment);
        if (f1Var2 != null && x0.I(2)) {
            Log.v("FragmentManager", "Removed fragment from active set " + fragment);
        }
    }

    public final d1 i(String str, d1 d1Var) {
        HashMap map = this.f2106c;
        return d1Var != null ? (d1) map.put(str, d1Var) : (d1) map.remove(str);
    }
}
