package androidx.fragment.app;

import android.util.Log;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelStore;
import java.util.HashMap;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class b1 extends ViewModel {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final a1 f2054m = new a1();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final boolean f2058j;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HashMap f2055e = new HashMap();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HashMap f2056h = new HashMap();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HashMap f2057i = new HashMap();

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f2059k = false;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f2060l = false;

    public b1(boolean z2) {
        this.f2058j = z2;
    }

    public final void a(Fragment fragment) {
        if (this.f2060l) {
            if (x0.I(2)) {
                Log.v("FragmentManager", "Ignoring addRetainedFragment as the state is already saved");
                return;
            }
            return;
        }
        HashMap map = this.f2055e;
        if (map.containsKey(fragment.mWho)) {
            return;
        }
        map.put(fragment.mWho, fragment);
        if (x0.I(2)) {
            Log.v("FragmentManager", "Updating retained Fragments: Added " + fragment);
        }
    }

    public final void b(Fragment fragment) {
        if (x0.I(3)) {
            Log.d("FragmentManager", "Clearing non-config state for " + fragment);
        }
        c(fragment.mWho);
    }

    public final void c(String str) {
        HashMap map = this.f2056h;
        b1 b1Var = (b1) map.get(str);
        if (b1Var != null) {
            b1Var.onCleared();
            map.remove(str);
        }
        HashMap map2 = this.f2057i;
        ViewModelStore viewModelStore = (ViewModelStore) map2.get(str);
        if (viewModelStore != null) {
            viewModelStore.clear();
            map2.remove(str);
        }
    }

    public final void d(Fragment fragment) {
        if (this.f2060l) {
            if (x0.I(2)) {
                Log.v("FragmentManager", "Ignoring removeRetainedFragment as the state is already saved");
            }
        } else {
            if ((this.f2055e.remove(fragment.mWho) != null) && x0.I(2)) {
                Log.v("FragmentManager", "Updating retained Fragments: Removed " + fragment);
            }
        }
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || b1.class != obj.getClass()) {
            return false;
        }
        b1 b1Var = (b1) obj;
        return this.f2055e.equals(b1Var.f2055e) && this.f2056h.equals(b1Var.f2056h) && this.f2057i.equals(b1Var.f2057i);
    }

    public final int hashCode() {
        return this.f2057i.hashCode() + ((this.f2056h.hashCode() + (this.f2055e.hashCode() * 31)) * 31);
    }

    @Override // androidx.lifecycle.ViewModel
    public final void onCleared() {
        if (x0.I(3)) {
            Log.d("FragmentManager", "onCleared called for " + this);
        }
        this.f2059k = true;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("FragmentManagerViewModel{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append("} Fragments (");
        Iterator it = this.f2055e.values().iterator();
        while (it.hasNext()) {
            sb2.append(it.next());
            if (it.hasNext()) {
                sb2.append(", ");
            }
        }
        sb2.append(") Child Non Config (");
        Iterator it2 = this.f2056h.keySet().iterator();
        while (it2.hasNext()) {
            sb2.append((String) it2.next());
            if (it2.hasNext()) {
                sb2.append(", ");
            }
        }
        sb2.append(") ViewModelStores (");
        Iterator it3 = this.f2057i.keySet().iterator();
        while (it3.hasNext()) {
            sb2.append((String) it3.next());
            if (it3.hasNext()) {
                sb2.append(", ");
            }
        }
        sb2.append(')');
        return sb2.toString();
    }
}
