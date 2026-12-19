package androidx.fragment.app;

import android.util.Log;
import android.view.ViewGroup;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class v1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ViewGroup f2217a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f2218b = new ArrayList();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayList f2219c = new ArrayList();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2220d = false;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f2221e = false;

    public v1(ViewGroup viewGroup) {
        this.f2217a = viewGroup;
    }

    public static v1 f(ViewGroup viewGroup, n0 n0Var) {
        Object tag = viewGroup.getTag(R.id.special_effects_controller_view_tag);
        if (tag instanceof v1) {
            return (v1) tag;
        }
        n0Var.getClass();
        m mVar = new m(viewGroup);
        viewGroup.setTag(R.id.special_effects_controller_view_tag, mVar);
        return mVar;
    }

    public static v1 g(ViewGroup viewGroup, x0 x0Var) {
        return f(viewGroup, x0Var.G());
    }

    public final void a(int i6, int i10, f1 f1Var) {
        synchronized (this.f2218b) {
            u0.d dVar = new u0.d();
            u1 u1VarD = d(f1Var.f2098c);
            if (u1VarD != null) {
                u1VarD.c(i6, i10);
                return;
            }
            u1 u1Var = new u1(i6, i10, f1Var, dVar);
            this.f2218b.add(u1Var);
            u1Var.f2211d.add(new t1(this, u1Var, 0));
            u1Var.f2211d.add(new t1(this, u1Var, 1));
        }
    }

    public abstract void b(ArrayList arrayList, boolean z2);

    public final void c() {
        if (this.f2221e) {
            return;
        }
        ViewGroup viewGroup = this.f2217a;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        if (!y0.n0.b(viewGroup)) {
            e();
            this.f2220d = false;
            return;
        }
        synchronized (this.f2218b) {
            if (!this.f2218b.isEmpty()) {
                ArrayList<u1> arrayList = new ArrayList(this.f2219c);
                this.f2219c.clear();
                for (u1 u1Var : arrayList) {
                    if (x0.I(2)) {
                        Log.v("FragmentManager", "SpecialEffectsController: Cancelling operation " + u1Var);
                    }
                    u1Var.a();
                    if (!u1Var.f2214g) {
                        this.f2219c.add(u1Var);
                    }
                }
                i();
                ArrayList arrayList2 = new ArrayList(this.f2218b);
                this.f2218b.clear();
                this.f2219c.addAll(arrayList2);
                if (x0.I(2)) {
                    Log.v("FragmentManager", "SpecialEffectsController: Executing pending operations");
                }
                Iterator it = arrayList2.iterator();
                while (it.hasNext()) {
                    ((u1) it.next()).d();
                }
                b(arrayList2, this.f2220d);
                this.f2220d = false;
                if (x0.I(2)) {
                    Log.v("FragmentManager", "SpecialEffectsController: Finished executing pending operations");
                }
            }
        }
    }

    public final u1 d(Fragment fragment) {
        for (u1 u1Var : this.f2218b) {
            if (u1Var.f2210c.equals(fragment) && !u1Var.f2213f) {
                return u1Var;
            }
        }
        return null;
    }

    public final void e() {
        if (x0.I(2)) {
            Log.v("FragmentManager", "SpecialEffectsController: Forcing all operations to complete");
        }
        ViewGroup viewGroup = this.f2217a;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        boolean zB = y0.n0.b(viewGroup);
        synchronized (this.f2218b) {
            i();
            Iterator it = this.f2218b.iterator();
            while (it.hasNext()) {
                ((u1) it.next()).d();
            }
            for (u1 u1Var : new ArrayList(this.f2219c)) {
                if (x0.I(2)) {
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append("SpecialEffectsController: ");
                    sb2.append(zB ? "" : "Container " + this.f2217a + " is not attached to window. ");
                    sb2.append("Cancelling running operation ");
                    sb2.append(u1Var);
                    Log.v("FragmentManager", sb2.toString());
                }
                u1Var.a();
            }
            for (u1 u1Var2 : new ArrayList(this.f2218b)) {
                if (x0.I(2)) {
                    StringBuilder sb3 = new StringBuilder();
                    sb3.append("SpecialEffectsController: ");
                    sb3.append(zB ? "" : "Container " + this.f2217a + " is not attached to window. ");
                    sb3.append("Cancelling pending operation ");
                    sb3.append(u1Var2);
                    Log.v("FragmentManager", sb3.toString());
                }
                u1Var2.a();
            }
        }
    }

    public final void h() {
        synchronized (this.f2218b) {
            i();
            this.f2221e = false;
            int size = this.f2218b.size();
            while (true) {
                size--;
                if (size < 0) {
                    break;
                }
                u1 u1Var = (u1) this.f2218b.get(size);
                int iC = android.support.v4.media.e.c(u1Var.f2210c.mView);
                if (u1Var.f2208a == 2 && iC != 2) {
                    this.f2221e = u1Var.f2210c.isPostponed();
                    break;
                }
            }
        }
    }

    public final void i() {
        for (u1 u1Var : this.f2218b) {
            if (u1Var.f2209b == 2) {
                u1Var.c(android.support.v4.media.e.b(u1Var.f2210c.requireView().getVisibility()), 1);
            }
        }
    }
}
