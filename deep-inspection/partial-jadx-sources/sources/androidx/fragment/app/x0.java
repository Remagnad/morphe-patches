package androidx.fragment.app;

import android.app.Activity;
import android.content.Context;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.Looper;
import android.os.Parcelable;
import android.util.Log;
import android.view.Menu;
import android.view.MenuInflater;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.b3;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.ViewModelProvider;
import androidx.lifecycle.ViewModelStoreOwner;
import androidx.preference.PreferenceHeaderFragmentCompat;
import com.honeyspace.common.performance.BinderChecker;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.samsung.android.service.EngineeringMode.EngineeringModeManager;
import com.sec.android.app.launcher.R;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes.dex */
public abstract class x0 {
    public final n0 A;
    public androidx.activity.result.e B;
    public androidx.activity.result.e C;
    public androidx.activity.result.e D;
    public boolean F;
    public boolean G;
    public boolean H;
    public boolean I;
    public boolean J;
    public ArrayList K;
    public ArrayList L;
    public ArrayList M;
    public b1 N;
    public final e O;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f2250b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public ArrayList f2252d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ArrayList f2253e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public androidx.activity.p f2255g;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ArrayList f2261m;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final m0 f2264p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final m0 f2265q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final m0 f2266r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final m0 f2267s;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public i0 f2270v;
    public g0 w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Fragment f2271x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Fragment f2272y;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f2249a = new ArrayList();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final g1 f2251c = new g1();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final k0 f2254f = new k0(this);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final o0 f2256h = new o0(this);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final AtomicInteger f2257i = new AtomicInteger();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Map f2258j = Collections.synchronizedMap(new HashMap());

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Map f2259k = Collections.synchronizedMap(new HashMap());

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Map f2260l = Collections.synchronizedMap(new HashMap());

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final l0 f2262n = new l0(this);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final CopyOnWriteArrayList f2263o = new CopyOnWriteArrayList();

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final p0 f2268t = new p0(this);

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f2269u = -1;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final q0 f2273z = new q0(this);
    public ArrayDeque E = new ArrayDeque();

    /* JADX WARN: Type inference failed for: r0v13, types: [androidx.fragment.app.m0] */
    /* JADX WARN: Type inference failed for: r0v14, types: [androidx.fragment.app.m0] */
    /* JADX WARN: Type inference failed for: r0v15, types: [androidx.fragment.app.m0] */
    /* JADX WARN: Type inference failed for: r0v16, types: [androidx.fragment.app.m0] */
    public x0() {
        final int i6 = 0;
        this.f2264p = new x0.a(this) { // from class: androidx.fragment.app.m0

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ x0 f2165b;

            {
                this.f2165b = this;
            }

            @Override // x0.a
            public final void accept(Object obj) {
                int i10 = i6;
                x0 x0Var = this.f2165b;
                switch (i10) {
                    case 0:
                        Configuration configuration = (Configuration) obj;
                        if (x0Var.K()) {
                            x0Var.i(false, configuration);
                        }
                        break;
                    case 1:
                        Integer num = (Integer) obj;
                        if (x0Var.K() && num.intValue() == 80) {
                            x0Var.m(false);
                            break;
                        }
                        break;
                    case 2:
                        n0.n nVar = (n0.n) obj;
                        if (x0Var.K()) {
                            x0Var.n(nVar.f17994a, false);
                        }
                        break;
                    default:
                        n0.r rVar = (n0.r) obj;
                        if (x0Var.K()) {
                            x0Var.s(rVar.f17995a, false);
                        }
                        break;
                }
            }
        };
        final int i10 = 1;
        this.f2265q = new x0.a(this) { // from class: androidx.fragment.app.m0

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ x0 f2165b;

            {
                this.f2165b = this;
            }

            @Override // x0.a
            public final void accept(Object obj) {
                int i11 = i10;
                x0 x0Var = this.f2165b;
                switch (i11) {
                    case 0:
                        Configuration configuration = (Configuration) obj;
                        if (x0Var.K()) {
                            x0Var.i(false, configuration);
                        }
                        break;
                    case 1:
                        Integer num = (Integer) obj;
                        if (x0Var.K() && num.intValue() == 80) {
                            x0Var.m(false);
                            break;
                        }
                        break;
                    case 2:
                        n0.n nVar = (n0.n) obj;
                        if (x0Var.K()) {
                            x0Var.n(nVar.f17994a, false);
                        }
                        break;
                    default:
                        n0.r rVar = (n0.r) obj;
                        if (x0Var.K()) {
                            x0Var.s(rVar.f17995a, false);
                        }
                        break;
                }
            }
        };
        final int i11 = 2;
        this.f2266r = new x0.a(this) { // from class: androidx.fragment.app.m0

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ x0 f2165b;

            {
                this.f2165b = this;
            }

            @Override // x0.a
            public final void accept(Object obj) {
                int i12 = i11;
                x0 x0Var = this.f2165b;
                switch (i12) {
                    case 0:
                        Configuration configuration = (Configuration) obj;
                        if (x0Var.K()) {
                            x0Var.i(false, configuration);
                        }
                        break;
                    case 1:
                        Integer num = (Integer) obj;
                        if (x0Var.K() && num.intValue() == 80) {
                            x0Var.m(false);
                            break;
                        }
                        break;
                    case 2:
                        n0.n nVar = (n0.n) obj;
                        if (x0Var.K()) {
                            x0Var.n(nVar.f17994a, false);
                        }
                        break;
                    default:
                        n0.r rVar = (n0.r) obj;
                        if (x0Var.K()) {
                            x0Var.s(rVar.f17995a, false);
                        }
                        break;
                }
            }
        };
        final int i12 = 3;
        this.f2267s = new x0.a(this) { // from class: androidx.fragment.app.m0

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ x0 f2165b;

            {
                this.f2165b = this;
            }

            @Override // x0.a
            public final void accept(Object obj) {
                int i13 = i12;
                x0 x0Var = this.f2165b;
                switch (i13) {
                    case 0:
                        Configuration configuration = (Configuration) obj;
                        if (x0Var.K()) {
                            x0Var.i(false, configuration);
                        }
                        break;
                    case 1:
                        Integer num = (Integer) obj;
                        if (x0Var.K() && num.intValue() == 80) {
                            x0Var.m(false);
                            break;
                        }
                        break;
                    case 2:
                        n0.n nVar = (n0.n) obj;
                        if (x0Var.K()) {
                            x0Var.n(nVar.f17994a, false);
                        }
                        break;
                    default:
                        n0.r rVar = (n0.r) obj;
                        if (x0Var.K()) {
                            x0Var.s(rVar.f17995a, false);
                        }
                        break;
                }
            }
        };
        this.A = new n0(i10, this);
        this.O = new e(i11, this);
    }

    public static boolean I(int i6) {
        return Log.isLoggable("FragmentManager", i6);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0031  */
    /* JADX WARN: Code duplicated, block: B:25:? A[RETURN, SYNTHETIC] */
    public static boolean J(Fragment fragment) {
        boolean z2;
        if (fragment.mHasMenu && fragment.mMenuVisible) {
            return true;
        }
        boolean zJ = false;
        for (Fragment fragment2 : fragment.mChildFragmentManager.f2251c.e()) {
            if (fragment2 != null) {
                zJ = J(fragment2);
            }
            if (zJ) {
                z2 = true;
                if (z2) {
                    return true;
                }
                return false;
            }
        }
        z2 = false;
        if (z2) {
            return true;
        }
        return false;
    }

    public static boolean L(Fragment fragment) {
        if (fragment == null) {
            return true;
        }
        x0 x0Var = fragment.mFragmentManager;
        return fragment.equals(x0Var.f2272y) && L(x0Var.f2271x);
    }

    public static void b0(Fragment fragment) {
        if (I(2)) {
            Log.v("FragmentManager", "show: " + fragment);
        }
        if (fragment.mHidden) {
            fragment.mHidden = false;
            fragment.mHiddenChanged = !fragment.mHiddenChanged;
        }
    }

    /* JADX WARN: Code duplicated, block: B:109:0x0215 A[PHI: r14
      0x0215: PHI (r14v9 int) = (r14v8 int), (r14v10 int) binds: [B:101:0x0203, B:103:0x0209] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:63:0x0153  */
    public final void A(ArrayList arrayList, ArrayList arrayList2, int i6, int i10) {
        ViewGroup viewGroup;
        g1 g1Var;
        g1 g1Var2;
        int i11;
        ArrayList arrayList3 = arrayList;
        boolean z2 = ((a) arrayList3.get(i6)).f2143p;
        ArrayList arrayList4 = this.M;
        if (arrayList4 == null) {
            this.M = new ArrayList();
        } else {
            arrayList4.clear();
        }
        ArrayList arrayList5 = this.M;
        g1 g1Var3 = this.f2251c;
        arrayList5.addAll(g1Var3.f());
        Fragment fragment = this.f2272y;
        int i12 = i6;
        boolean z3 = false;
        while (true) {
            int i13 = 1;
            if (i12 >= i10) {
                g1 g1Var4 = g1Var3;
                this.M.clear();
                if (!z2 && this.f2269u >= 1) {
                    for (int i14 = i6; i14 < i10; i14++) {
                        Iterator it = ((a) arrayList.get(i14)).f2128a.iterator();
                        while (it.hasNext()) {
                            Fragment fragment2 = ((h1) it.next()).f2113b;
                            if (fragment2 == null || fragment2.mFragmentManager == null) {
                                g1Var = g1Var4;
                            } else {
                                g1Var = g1Var4;
                                g1Var.g(g(fragment2));
                            }
                            g1Var4 = g1Var;
                        }
                    }
                }
                for (int i15 = i6; i15 < i10; i15++) {
                    a aVar = (a) arrayList.get(i15);
                    if (!((Boolean) arrayList2.get(i15)).booleanValue()) {
                        aVar.f(1);
                        ArrayList arrayList6 = aVar.f2128a;
                        int size = arrayList6.size();
                        int i16 = 0;
                        while (i16 < size) {
                            h1 h1Var = (h1) arrayList6.get(i16);
                            Fragment fragment3 = h1Var.f2113b;
                            if (fragment3 != null) {
                                fragment3.mBeingSaved = false;
                                fragment3.setPopDirection(false);
                                fragment3.setNextTransition(aVar.f2133f);
                                fragment3.setSharedElementNames(aVar.f2141n, aVar.f2142o);
                            }
                            int i17 = h1Var.f2112a;
                            x0 x0Var = aVar.f2034q;
                            switch (i17) {
                                case 1:
                                    aVar = aVar;
                                    fragment3.setAnimations(h1Var.f2115d, h1Var.f2116e, h1Var.f2117f, h1Var.f2118g);
                                    x0Var.X(fragment3, false);
                                    x0Var.a(fragment3);
                                    i16++;
                                    aVar = aVar;
                                    break;
                                case 2:
                                default:
                                    throw new IllegalArgumentException("Unknown cmd: " + h1Var.f2112a);
                                case 3:
                                    fragment3.setAnimations(h1Var.f2115d, h1Var.f2116e, h1Var.f2117f, h1Var.f2118g);
                                    x0Var.S(fragment3);
                                    i16++;
                                    aVar = aVar;
                                    break;
                                case 4:
                                    fragment3.setAnimations(h1Var.f2115d, h1Var.f2116e, h1Var.f2117f, h1Var.f2118g);
                                    x0Var.H(fragment3);
                                    i16++;
                                    aVar = aVar;
                                    break;
                                case 5:
                                    fragment3.setAnimations(h1Var.f2115d, h1Var.f2116e, h1Var.f2117f, h1Var.f2118g);
                                    x0Var.X(fragment3, false);
                                    b0(fragment3);
                                    i16++;
                                    aVar = aVar;
                                    break;
                                case 6:
                                    fragment3.setAnimations(h1Var.f2115d, h1Var.f2116e, h1Var.f2117f, h1Var.f2118g);
                                    x0Var.h(fragment3);
                                    i16++;
                                    aVar = aVar;
                                    break;
                                case 7:
                                    fragment3.setAnimations(h1Var.f2115d, h1Var.f2116e, h1Var.f2117f, h1Var.f2118g);
                                    x0Var.X(fragment3, false);
                                    x0Var.c(fragment3);
                                    i16++;
                                    aVar = aVar;
                                    break;
                                case 8:
                                    x0Var.Z(fragment3);
                                    i16++;
                                    aVar = aVar;
                                    break;
                                case 9:
                                    x0Var.Z(null);
                                    i16++;
                                    aVar = aVar;
                                    break;
                                case 10:
                                    x0Var.Y(fragment3, h1Var.f2120i);
                                    i16++;
                                    aVar = aVar;
                                    break;
                            }
                        }
                    } else {
                        aVar.f(-1);
                        ArrayList arrayList7 = aVar.f2128a;
                        boolean z9 = true;
                        int size2 = arrayList7.size() - 1;
                        while (size2 >= 0) {
                            h1 h1Var2 = (h1) arrayList7.get(size2);
                            Fragment fragment4 = h1Var2.f2113b;
                            if (fragment4 != null) {
                                fragment4.mBeingSaved = false;
                                fragment4.setPopDirection(z9);
                                int i18 = aVar.f2133f;
                                int i19 = 8194;
                                int i20 = EngineeringModeManager.EmPacketManager.EmType.ISSU_SYSTEM_ID;
                                if (i18 != 4097) {
                                    if (i18 != 8194) {
                                        i19 = 8197;
                                        i20 = 4100;
                                        if (i18 == 8197) {
                                            i19 = i20;
                                        } else if (i18 == 4099) {
                                            i19 = 4099;
                                        } else if (i18 != 4100) {
                                            i19 = 0;
                                        }
                                    } else {
                                        i19 = i20;
                                    }
                                }
                                fragment4.setNextTransition(i19);
                                fragment4.setSharedElementNames(aVar.f2142o, aVar.f2141n);
                            }
                            int i21 = h1Var2.f2112a;
                            x0 x0Var2 = aVar.f2034q;
                            switch (i21) {
                                case 1:
                                    fragment4.setAnimations(h1Var2.f2115d, h1Var2.f2116e, h1Var2.f2117f, h1Var2.f2118g);
                                    x0Var2.X(fragment4, true);
                                    x0Var2.S(fragment4);
                                    break;
                                case 2:
                                default:
                                    throw new IllegalArgumentException("Unknown cmd: " + h1Var2.f2112a);
                                case 3:
                                    fragment4.setAnimations(h1Var2.f2115d, h1Var2.f2116e, h1Var2.f2117f, h1Var2.f2118g);
                                    x0Var2.a(fragment4);
                                    break;
                                case 4:
                                    fragment4.setAnimations(h1Var2.f2115d, h1Var2.f2116e, h1Var2.f2117f, h1Var2.f2118g);
                                    x0Var2.getClass();
                                    b0(fragment4);
                                    break;
                                case 5:
                                    fragment4.setAnimations(h1Var2.f2115d, h1Var2.f2116e, h1Var2.f2117f, h1Var2.f2118g);
                                    x0Var2.X(fragment4, true);
                                    x0Var2.H(fragment4);
                                    break;
                                case 6:
                                    fragment4.setAnimations(h1Var2.f2115d, h1Var2.f2116e, h1Var2.f2117f, h1Var2.f2118g);
                                    x0Var2.c(fragment4);
                                    break;
                                case 7:
                                    fragment4.setAnimations(h1Var2.f2115d, h1Var2.f2116e, h1Var2.f2117f, h1Var2.f2118g);
                                    x0Var2.X(fragment4, true);
                                    x0Var2.h(fragment4);
                                    break;
                                case 8:
                                    x0Var2.Z(null);
                                    break;
                                case 9:
                                    x0Var2.Z(fragment4);
                                    break;
                                case 10:
                                    x0Var2.Y(fragment4, h1Var2.f2119h);
                                    break;
                            }
                            size2--;
                            z9 = true;
                        }
                    }
                }
                boolean zBooleanValue = ((Boolean) arrayList2.get(i10 - 1)).booleanValue();
                for (int i22 = i6; i22 < i10; i22++) {
                    a aVar2 = (a) arrayList.get(i22);
                    if (zBooleanValue) {
                        for (int size3 = aVar2.f2128a.size() - 1; size3 >= 0; size3--) {
                            Fragment fragment5 = ((h1) aVar2.f2128a.get(size3)).f2113b;
                            if (fragment5 != null) {
                                g(fragment5).j();
                            }
                        }
                    } else {
                        Iterator it2 = aVar2.f2128a.iterator();
                        while (it2.hasNext()) {
                            Fragment fragment6 = ((h1) it2.next()).f2113b;
                            if (fragment6 != null) {
                                g(fragment6).j();
                            }
                        }
                    }
                }
                M(this.f2269u, true);
                HashSet<v1> hashSet = new HashSet();
                for (int i23 = i6; i23 < i10; i23++) {
                    Iterator it3 = ((a) arrayList.get(i23)).f2128a.iterator();
                    while (it3.hasNext()) {
                        Fragment fragment7 = ((h1) it3.next()).f2113b;
                        if (fragment7 != null && (viewGroup = fragment7.mContainer) != null) {
                            hashSet.add(v1.f(viewGroup, G()));
                        }
                    }
                }
                for (v1 v1Var : hashSet) {
                    v1Var.f2220d = zBooleanValue;
                    v1Var.h();
                    v1Var.c();
                }
                for (int i24 = i6; i24 < i10; i24++) {
                    a aVar3 = (a) arrayList.get(i24);
                    if (((Boolean) arrayList2.get(i24)).booleanValue() && aVar3.f2036s >= 0) {
                        aVar3.f2036s = -1;
                    }
                    aVar3.getClass();
                }
                if (!z3 || this.f2261m == null) {
                    return;
                }
                for (int i25 = 0; i25 < this.f2261m.size(); i25++) {
                    s2.t tVar = (s2.t) this.f2261m.get(i25);
                    tVar.getClass();
                    int i26 = PreferenceHeaderFragmentCompat.f3046h;
                    PreferenceHeaderFragmentCompat preferenceHeaderFragmentCompat = tVar.f21908a;
                    gi.k.m(preferenceHeaderFragmentCompat, "this$0");
                    s2.u uVar = preferenceHeaderFragmentCompat.f3047e;
                    gi.k.j(uVar);
                    ArrayList arrayList8 = preferenceHeaderFragmentCompat.getChildFragmentManager().f2252d;
                    uVar.b((arrayList8 != null ? arrayList8.size() : 0) == 0);
                }
                return;
            }
            a aVar4 = (a) arrayList3.get(i12);
            if (((Boolean) arrayList2.get(i12)).booleanValue()) {
                g1Var2 = g1Var3;
                int i27 = 1;
                ArrayList arrayList9 = this.M;
                ArrayList arrayList10 = aVar4.f2128a;
                int size4 = arrayList10.size() - 1;
                while (size4 >= 0) {
                    h1 h1Var3 = (h1) arrayList10.get(size4);
                    int i28 = h1Var3.f2112a;
                    if (i28 != i27) {
                        if (i28 != 3) {
                            switch (i28) {
                                case 6:
                                    arrayList9.add(h1Var3.f2113b);
                                    break;
                                case 8:
                                    fragment = null;
                                    break;
                                case 9:
                                    fragment = h1Var3.f2113b;
                                    break;
                                case 10:
                                    h1Var3.f2120i = h1Var3.f2119h;
                                    break;
                            }
                        } else {
                            arrayList9.add(h1Var3.f2113b);
                        }
                        size4--;
                        i27 = 1;
                    }
                    arrayList9.remove(h1Var3.f2113b);
                    size4--;
                    i27 = 1;
                }
            } else {
                ArrayList arrayList11 = this.M;
                int i29 = 0;
                while (true) {
                    ArrayList arrayList12 = aVar4.f2128a;
                    if (i29 < arrayList12.size()) {
                        h1 h1Var4 = (h1) arrayList12.get(i29);
                        int i30 = h1Var4.f2112a;
                        if (i30 != i13) {
                            if (i30 != 2) {
                                if (i30 == 3 || i30 == 6) {
                                    arrayList11.remove(h1Var4.f2113b);
                                    Fragment fragment8 = h1Var4.f2113b;
                                    if (fragment8 == fragment) {
                                        arrayList12.add(i29, new h1(fragment8, 9));
                                        i29++;
                                        g1Var3 = g1Var3;
                                        i11 = 1;
                                        fragment = null;
                                    }
                                } else if (i30 == 7) {
                                    i11 = 1;
                                } else if (i30 == 8) {
                                    arrayList12.add(i29, new h1(9, fragment));
                                    h1Var4.f2114c = true;
                                    i29++;
                                    fragment = h1Var4.f2113b;
                                }
                                g1Var3 = g1Var3;
                                i11 = 1;
                            } else {
                                Fragment fragment9 = h1Var4.f2113b;
                                int i31 = fragment9.mContainerId;
                                int size5 = arrayList11.size() - 1;
                                boolean z10 = false;
                                while (size5 >= 0) {
                                    g1 g1Var5 = g1Var3;
                                    Fragment fragment10 = (Fragment) arrayList11.get(size5);
                                    if (fragment10.mContainerId == i31) {
                                        if (fragment10 == fragment9) {
                                            z10 = true;
                                        } else {
                                            if (fragment10 == fragment) {
                                                arrayList12.add(i29, new h1(9, fragment10));
                                                i29++;
                                                fragment = null;
                                            }
                                            h1 h1Var5 = new h1(3, fragment10);
                                            h1Var5.f2115d = h1Var4.f2115d;
                                            h1Var5.f2117f = h1Var4.f2117f;
                                            h1Var5.f2116e = h1Var4.f2116e;
                                            h1Var5.f2118g = h1Var4.f2118g;
                                            arrayList12.add(i29, h1Var5);
                                            arrayList11.remove(fragment10);
                                            i29++;
                                            fragment = fragment;
                                        }
                                    }
                                    size5--;
                                    g1Var3 = g1Var5;
                                }
                                g1Var3 = g1Var3;
                                i11 = 1;
                                if (z10) {
                                    arrayList12.remove(i29);
                                    i29--;
                                } else {
                                    h1Var4.f2112a = 1;
                                    h1Var4.f2114c = true;
                                    arrayList11.add(fragment9);
                                }
                            }
                            i29 += i11;
                            i13 = i11;
                            g1Var3 = g1Var3;
                        } else {
                            i11 = i13;
                        }
                        arrayList11.add(h1Var4.f2113b);
                        i29 += i11;
                        i13 = i11;
                        g1Var3 = g1Var3;
                    } else {
                        g1Var2 = g1Var3;
                    }
                }
            }
            z3 = z3 || aVar4.f2134g;
            i12++;
            arrayList3 = arrayList;
            g1Var3 = g1Var2;
        }
    }

    public final Fragment B(String str) {
        return this.f2251c.b(str);
    }

    public final Fragment C(int i6) {
        g1 g1Var = this.f2251c;
        ArrayList arrayList = g1Var.f2104a;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                for (f1 f1Var : g1Var.f2105b.values()) {
                    if (f1Var != null) {
                        Fragment fragment = f1Var.f2098c;
                        if (fragment.mFragmentId == i6) {
                            return fragment;
                        }
                    }
                }
                return null;
            }
            Fragment fragment2 = (Fragment) arrayList.get(size);
            if (fragment2 != null && fragment2.mFragmentId == i6) {
                return fragment2;
            }
        }
    }

    public final Fragment D(String str) {
        g1 g1Var = this.f2251c;
        ArrayList arrayList = g1Var.f2104a;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                for (f1 f1Var : g1Var.f2105b.values()) {
                    if (f1Var != null) {
                        Fragment fragment = f1Var.f2098c;
                        if (str.equals(fragment.mTag)) {
                            return fragment;
                        }
                    }
                }
                return null;
            }
            Fragment fragment2 = (Fragment) arrayList.get(size);
            if (fragment2 != null && str.equals(fragment2.mTag)) {
                return fragment2;
            }
        }
    }

    public final ViewGroup E(Fragment fragment) {
        ViewGroup viewGroup = fragment.mContainer;
        if (viewGroup != null) {
            return viewGroup;
        }
        if (fragment.mContainerId > 0 && this.w.c()) {
            View viewB = this.w.b(fragment.mContainerId);
            if (viewB instanceof ViewGroup) {
                return (ViewGroup) viewB;
            }
        }
        return null;
    }

    public final q0 F() {
        Fragment fragment = this.f2271x;
        return fragment != null ? fragment.mFragmentManager.F() : this.f2273z;
    }

    public final n0 G() {
        Fragment fragment = this.f2271x;
        return fragment != null ? fragment.mFragmentManager.G() : this.A;
    }

    public final void H(Fragment fragment) {
        if (I(2)) {
            Log.v("FragmentManager", "hide: " + fragment);
        }
        if (fragment.mHidden) {
            return;
        }
        fragment.mHidden = true;
        fragment.mHiddenChanged = true ^ fragment.mHiddenChanged;
        a0(fragment);
    }

    public final boolean K() {
        Fragment fragment = this.f2271x;
        if (fragment == null) {
            return true;
        }
        return fragment.isAdded() && this.f2271x.getParentFragmentManager().K();
    }

    public final void M(int i6, boolean z2) {
        HashMap map;
        i0 i0Var;
        if (this.f2270v == null && i6 != -1) {
            throw new IllegalStateException("No activity");
        }
        if (z2 || i6 != this.f2269u) {
            this.f2269u = i6;
            g1 g1Var = this.f2251c;
            Iterator it = g1Var.f2104a.iterator();
            while (true) {
                boolean zHasNext = it.hasNext();
                map = g1Var.f2105b;
                if (!zHasNext) {
                    break;
                }
                f1 f1Var = (f1) map.get(((Fragment) it.next()).mWho);
                if (f1Var != null) {
                    f1Var.j();
                }
            }
            int size = map.size();
            Iterator it2 = map.values().iterator();
            while (true) {
                boolean z3 = false;
                if (!it2.hasNext()) {
                    break;
                }
                f1 f1Var2 = (f1) it2.next();
                if (f1Var2 != null) {
                    f1Var2.j();
                    Fragment fragment = f1Var2.f2098c;
                    if (fragment.mRemoving && !fragment.isInBackStack()) {
                        z3 = true;
                    }
                    if (z3) {
                        if (fragment.mBeingSaved && !g1Var.f2106c.containsKey(fragment.mWho)) {
                            f1Var2.m();
                        }
                        g1Var.h(f1Var2);
                    }
                }
                if (size != map.size()) {
                    Log.d("FragmentManager", g1Var + "[enhanced for loop] expected Active size is " + size + ", but " + map.size());
                }
            }
            c0();
            if (this.F && (i0Var = this.f2270v) != null && this.f2269u == 7) {
                ((c0) i0Var).f2063k.invalidateOptionsMenu();
                this.F = false;
            }
        }
    }

    public final void N() {
        if (this.f2270v == null) {
            return;
        }
        this.G = false;
        this.H = false;
        this.N.f2060l = false;
        for (Fragment fragment : this.f2251c.f()) {
            if (fragment != null) {
                fragment.noteStateNotSaved();
            }
        }
    }

    public final void O(int i6, boolean z2) {
        if (i6 < 0) {
            throw new IllegalArgumentException(android.support.v4.media.e.l("Bad id: ", i6));
        }
        w(new w0(this, i6), z2);
    }

    public final boolean P() {
        return Q(-1, 0);
    }

    public final boolean Q(int i6, int i10) {
        y(false);
        x(true);
        Fragment fragment = this.f2272y;
        if (fragment != null && i6 < 0 && fragment.getChildFragmentManager().P()) {
            return true;
        }
        boolean zR = R(this.K, this.L, null, i6, i10);
        if (zR) {
            this.f2250b = true;
            try {
                T(this.K, this.L);
                e();
            } catch (Throwable th2) {
                e();
                throw th2;
            }
        }
        e0();
        if (this.J) {
            this.J = false;
            c0();
        }
        this.f2251c.f2105b.values().removeAll(Collections.singleton(null));
        return zR;
    }

    public final boolean R(ArrayList arrayList, ArrayList arrayList2, String str, int i6, int i10) {
        boolean z2 = (i10 & 1) != 0;
        ArrayList arrayList3 = this.f2252d;
        int size = -1;
        if (arrayList3 != null && !arrayList3.isEmpty()) {
            if (str != null || i6 >= 0) {
                int size2 = this.f2252d.size() - 1;
                while (size2 >= 0) {
                    a aVar = (a) this.f2252d.get(size2);
                    if ((str != null && str.equals(aVar.f2136i)) || (i6 >= 0 && i6 == aVar.f2036s)) {
                        break;
                    }
                    size2--;
                }
                if (size2 >= 0) {
                    if (z2) {
                        while (size2 > 0) {
                            int i11 = size2 - 1;
                            a aVar2 = (a) this.f2252d.get(i11);
                            if ((str == null || !str.equals(aVar2.f2136i)) && (i6 < 0 || i6 != aVar2.f2036s)) {
                                break;
                            }
                            size2 = i11;
                        }
                    } else if (size2 != this.f2252d.size() - 1) {
                        size2++;
                    }
                    size = size2;
                } else {
                    size = size2;
                }
            } else {
                size = z2 ? 0 : (-1) + this.f2252d.size();
            }
        }
        if (size < 0) {
            return false;
        }
        for (int size3 = this.f2252d.size() - 1; size3 >= size; size3--) {
            arrayList.add((a) this.f2252d.remove(size3));
            arrayList2.add(Boolean.TRUE);
        }
        return true;
    }

    public final void S(Fragment fragment) {
        if (I(2)) {
            Log.v("FragmentManager", "remove: " + fragment + " nesting=" + fragment.mBackStackNesting);
        }
        boolean z2 = !fragment.isInBackStack();
        if (!fragment.mDetached || z2) {
            g1 g1Var = this.f2251c;
            synchronized (g1Var.f2104a) {
                g1Var.f2104a.remove(fragment);
            }
            fragment.mAdded = false;
            if (J(fragment)) {
                this.F = true;
            }
            fragment.mRemoving = true;
            a0(fragment);
        }
    }

    public final void T(ArrayList arrayList, ArrayList arrayList2) {
        if (arrayList.isEmpty()) {
            return;
        }
        if (arrayList.size() != arrayList2.size()) {
            throw new IllegalStateException("Internal error with the back stack records");
        }
        int size = arrayList.size();
        int i6 = 0;
        int i10 = 0;
        while (i6 < size) {
            if (!((a) arrayList.get(i6)).f2143p) {
                if (i10 != i6) {
                    A(arrayList, arrayList2, i10, i6);
                }
                i10 = i6 + 1;
                if (((Boolean) arrayList2.get(i6)).booleanValue()) {
                    while (i10 < size && ((Boolean) arrayList2.get(i10)).booleanValue() && !((a) arrayList.get(i10)).f2143p) {
                        i10++;
                    }
                }
                A(arrayList, arrayList2, i6, i10);
                i6 = i10 - 1;
            }
            i6++;
        }
        if (i10 != size) {
            A(arrayList, arrayList2, i10, size);
        }
    }

    public final void U(Parcelable parcelable) {
        l0 l0Var;
        int i6;
        f1 f1Var;
        Bundle bundle;
        Bundle bundle2;
        Bundle bundle3 = (Bundle) parcelable;
        for (String str : bundle3.keySet()) {
            if (str.startsWith("result_") && (bundle2 = bundle3.getBundle(str)) != null) {
                bundle2.setClassLoader(this.f2270v.f2125h.getClassLoader());
                this.f2259k.put(str.substring(7), bundle2);
            }
        }
        ArrayList<d1> arrayList = new ArrayList();
        for (String str2 : bundle3.keySet()) {
            if (str2.startsWith("fragment_") && (bundle = bundle3.getBundle(str2)) != null) {
                bundle.setClassLoader(this.f2270v.f2125h.getClassLoader());
                arrayList.add((d1) bundle.getParcelable("state"));
            }
        }
        g1 g1Var = this.f2251c;
        HashMap map = g1Var.f2106c;
        map.clear();
        for (d1 d1Var : arrayList) {
            map.put(d1Var.f2070h, d1Var);
        }
        z0 z0Var = (z0) bundle3.getParcelable("state");
        if (z0Var == null) {
            return;
        }
        HashMap map2 = g1Var.f2105b;
        map2.clear();
        Log.d("FragmentManager", g1Var + " clear Active Fragments: " + map2 + ", mActive size: " + map2.size());
        Iterator it = z0Var.f2274e.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            l0Var = this.f2262n;
            if (!zHasNext) {
                break;
            }
            d1 d1VarI = g1Var.i((String) it.next(), null);
            if (d1VarI != null) {
                Fragment fragment = (Fragment) this.N.f2055e.get(d1VarI.f2070h);
                if (fragment != null) {
                    if (I(2)) {
                        Log.v("FragmentManager", "restoreSaveState: re-attaching retained " + fragment);
                    }
                    f1Var = new f1(l0Var, g1Var, fragment, d1VarI);
                } else {
                    f1Var = new f1(this.f2262n, this.f2251c, this.f2270v.f2125h.getClassLoader(), F(), d1VarI);
                }
                Fragment fragment2 = f1Var.f2098c;
                fragment2.mFragmentManager = this;
                if (I(2)) {
                    Log.v("FragmentManager", "restoreSaveState: active (" + fragment2.mWho + "): " + fragment2);
                }
                f1Var.k(this.f2270v.f2125h.getClassLoader());
                g1Var.g(f1Var);
                f1Var.f2100e = this.f2269u;
            }
        }
        b1 b1Var = this.N;
        b1Var.getClass();
        Iterator it2 = new ArrayList(b1Var.f2055e.values()).iterator();
        while (true) {
            if (!it2.hasNext()) {
                break;
            }
            Fragment fragment3 = (Fragment) it2.next();
            if ((map2.get(fragment3.mWho) != null ? 1 : 0) == 0) {
                if (I(2)) {
                    Log.v("FragmentManager", "Discarding retained Fragment " + fragment3 + " that was not found in the set of active Fragments " + z0Var.f2274e);
                }
                this.N.d(fragment3);
                fragment3.mFragmentManager = this;
                f1 f1Var2 = new f1(l0Var, g1Var, fragment3);
                f1Var2.f2100e = 1;
                f1Var2.j();
                fragment3.mRemoving = true;
                f1Var2.j();
            }
        }
        ArrayList<String> arrayList2 = z0Var.f2275h;
        g1Var.f2104a.clear();
        if (arrayList2 != null) {
            for (String str3 : arrayList2) {
                Fragment fragmentB = g1Var.b(str3);
                if (fragmentB == null) {
                    throw new IllegalStateException(android.support.v4.media.e.r("No instantiated fragment for (", str3, ")"));
                }
                if (I(2)) {
                    Log.v("FragmentManager", "restoreSaveState: added (" + str3 + "): " + fragmentB);
                }
                g1Var.a(fragmentB);
            }
        }
        if (z0Var.f2276i != null) {
            this.f2252d = new ArrayList(z0Var.f2276i.length);
            int i10 = 0;
            while (true) {
                b[] bVarArr = z0Var.f2276i;
                if (i10 >= bVarArr.length) {
                    break;
                }
                b bVar = bVarArr[i10];
                bVar.getClass();
                a aVar = new a(this);
                int i11 = 0;
                int i12 = 0;
                while (true) {
                    int[] iArr = bVar.f2038e;
                    if (i11 >= iArr.length) {
                        break;
                    }
                    h1 h1Var = new h1();
                    int i13 = i11 + 1;
                    h1Var.f2112a = iArr[i11];
                    if (I(2)) {
                        Log.v("FragmentManager", "Instantiate " + aVar + " op #" + i12 + " base fragment #" + iArr[i13]);
                    }
                    h1Var.f2119h = Lifecycle.State.values()[bVar.f2040i[i12]];
                    h1Var.f2120i = Lifecycle.State.values()[bVar.f2041j[i12]];
                    int i14 = i13 + 1;
                    h1Var.f2114c = iArr[i13] != 0;
                    int i15 = i14 + 1;
                    int i16 = iArr[i14];
                    h1Var.f2115d = i16;
                    int i17 = i15 + 1;
                    int i18 = iArr[i15];
                    h1Var.f2116e = i18;
                    int i19 = i17 + 1;
                    int i20 = iArr[i17];
                    h1Var.f2117f = i20;
                    int i21 = iArr[i19];
                    h1Var.f2118g = i21;
                    aVar.f2129b = i16;
                    aVar.f2130c = i18;
                    aVar.f2131d = i20;
                    aVar.f2132e = i21;
                    aVar.b(h1Var);
                    i12++;
                    i11 = i19 + 1;
                }
                aVar.f2133f = bVar.f2042k;
                aVar.f2136i = bVar.f2043l;
                aVar.f2134g = true;
                aVar.f2137j = bVar.f2045n;
                aVar.f2138k = bVar.f2046o;
                aVar.f2139l = bVar.f2047p;
                aVar.f2140m = bVar.f2048q;
                aVar.f2141n = bVar.f2049r;
                aVar.f2142o = bVar.f2050s;
                aVar.f2143p = bVar.f2051t;
                aVar.f2036s = bVar.f2044m;
                int i22 = 0;
                while (true) {
                    ArrayList arrayList3 = bVar.f2039h;
                    if (i22 >= arrayList3.size()) {
                        break;
                    }
                    String str4 = (String) arrayList3.get(i22);
                    if (str4 != null) {
                        ((h1) aVar.f2128a.get(i22)).f2113b = B(str4);
                    }
                    i22++;
                }
                aVar.f(1);
                if (I(2)) {
                    StringBuilder sbF = b3.f("restoreAllState: back stack #", i10, " (index ");
                    sbF.append(aVar.f2036s);
                    sbF.append("): ");
                    sbF.append(aVar);
                    Log.v("FragmentManager", sbF.toString());
                    PrintWriter printWriter = new PrintWriter(new x0.b(1));
                    aVar.i(BinderChecker.LINE_PREFIX, printWriter, false);
                    printWriter.close();
                }
                this.f2252d.add(aVar);
                i10++;
            }
        } else {
            this.f2252d = null;
        }
        this.f2257i.set(z0Var.f2277j);
        String str5 = z0Var.f2278k;
        if (str5 != null) {
            Fragment fragmentB2 = B(str5);
            this.f2272y = fragmentB2;
            r(fragmentB2);
        }
        ArrayList arrayList4 = z0Var.f2279l;
        if (arrayList4 != null) {
            for (i6 = 0; i6 < arrayList4.size(); i6++) {
                this.f2258j.put((String) arrayList4.get(i6), (c) z0Var.f2280m.get(i6));
            }
        }
        this.E = new ArrayDeque(z0Var.f2281n);
    }

    public final Bundle V() {
        int i6;
        b[] bVarArr;
        ArrayList arrayList;
        int size;
        Bundle bundle = new Bundle();
        Iterator it = f().iterator();
        while (true) {
            if (!it.hasNext()) {
                break;
            }
            v1 v1Var = (v1) it.next();
            if (v1Var.f2221e) {
                if (I(2)) {
                    Log.v("FragmentManager", "SpecialEffectsController: Forcing postponed operations");
                }
                v1Var.f2221e = false;
                v1Var.c();
            }
        }
        Iterator it2 = f().iterator();
        while (it2.hasNext()) {
            ((v1) it2.next()).e();
        }
        y(true);
        this.G = true;
        this.N.f2060l = true;
        g1 g1Var = this.f2251c;
        g1Var.getClass();
        HashMap map = g1Var.f2105b;
        ArrayList arrayList2 = new ArrayList(map.size());
        for (f1 f1Var : map.values()) {
            if (f1Var != null) {
                f1Var.m();
                Fragment fragment = f1Var.f2098c;
                arrayList2.add(fragment.mWho);
                if (I(2)) {
                    Log.v("FragmentManager", "Saved state of " + fragment + ": " + fragment.mSavedFragmentState);
                }
            }
        }
        g1 g1Var2 = this.f2251c;
        g1Var2.getClass();
        ArrayList<d1> arrayList3 = new ArrayList(g1Var2.f2106c.values());
        if (!arrayList3.isEmpty()) {
            g1 g1Var3 = this.f2251c;
            synchronized (g1Var3.f2104a) {
                bVarArr = null;
                if (g1Var3.f2104a.isEmpty()) {
                    arrayList = null;
                } else {
                    arrayList = new ArrayList(g1Var3.f2104a.size());
                    for (Fragment fragment2 : g1Var3.f2104a) {
                        arrayList.add(fragment2.mWho);
                        if (I(2)) {
                            Log.v("FragmentManager", "saveAllState: adding fragment (" + fragment2.mWho + "): " + fragment2);
                        }
                    }
                }
            }
            ArrayList arrayList4 = this.f2252d;
            if (arrayList4 != null && (size = arrayList4.size()) > 0) {
                bVarArr = new b[size];
                for (i6 = 0; i6 < size; i6++) {
                    bVarArr[i6] = new b((a) this.f2252d.get(i6));
                    if (I(2)) {
                        StringBuilder sbF = b3.f("saveAllState: adding back stack #", i6, ": ");
                        sbF.append(this.f2252d.get(i6));
                        Log.v("FragmentManager", sbF.toString());
                    }
                }
            }
            z0 z0Var = new z0();
            z0Var.f2274e = arrayList2;
            z0Var.f2275h = arrayList;
            z0Var.f2276i = bVarArr;
            z0Var.f2277j = this.f2257i.get();
            Fragment fragment3 = this.f2272y;
            if (fragment3 != null) {
                z0Var.f2278k = fragment3.mWho;
            }
            z0Var.f2279l.addAll(this.f2258j.keySet());
            z0Var.f2280m.addAll(this.f2258j.values());
            z0Var.f2281n = new ArrayList(this.E);
            bundle.putParcelable("state", z0Var);
            for (String str : this.f2259k.keySet()) {
                bundle.putBundle(android.support.v4.media.e.q("result_", str), (Bundle) this.f2259k.get(str));
            }
            for (d1 d1Var : arrayList3) {
                Bundle bundle2 = new Bundle();
                bundle2.putParcelable("state", d1Var);
                bundle.putBundle("fragment_" + d1Var.f2070h, bundle2);
            }
        } else if (I(2)) {
            Log.v("FragmentManager", "saveAllState: no fragments!");
        }
        return bundle;
    }

    public final void W() {
        synchronized (this.f2249a) {
            boolean z2 = true;
            if (this.f2249a.size() != 1) {
                z2 = false;
            }
            if (z2) {
                this.f2270v.f2126i.removeCallbacks(this.O);
                this.f2270v.f2126i.post(this.O);
                e0();
            }
        }
    }

    public final void X(Fragment fragment, boolean z2) {
        ViewGroup viewGroupE = E(fragment);
        if (viewGroupE == null || !(viewGroupE instanceof FragmentContainerView)) {
            return;
        }
        ((FragmentContainerView) viewGroupE).setDrawDisappearingViewsLast(!z2);
    }

    public final void Y(Fragment fragment, Lifecycle.State state) {
        if (fragment.equals(B(fragment.mWho)) && (fragment.mHost == null || fragment.mFragmentManager == this)) {
            fragment.mMaxState = state;
            return;
        }
        throw new IllegalArgumentException("Fragment " + fragment + " is not an active fragment of FragmentManager " + this);
    }

    public final void Z(Fragment fragment) {
        if (fragment == null || (fragment.equals(B(fragment.mWho)) && (fragment.mHost == null || fragment.mFragmentManager == this))) {
            Fragment fragment2 = this.f2272y;
            this.f2272y = fragment;
            r(fragment2);
            r(this.f2272y);
            return;
        }
        throw new IllegalArgumentException("Fragment " + fragment + " is not an active fragment of FragmentManager " + this);
    }

    public final f1 a(Fragment fragment) {
        String str = fragment.mPreviousWho;
        if (str != null) {
            n1.c.d(fragment, str);
        }
        if (I(2)) {
            Log.v("FragmentManager", "add: " + fragment);
        }
        f1 f1VarG = g(fragment);
        fragment.mFragmentManager = this;
        g1 g1Var = this.f2251c;
        g1Var.g(f1VarG);
        if (!fragment.mDetached) {
            g1Var.a(fragment);
            fragment.mRemoving = false;
            if (fragment.mView == null) {
                fragment.mHiddenChanged = false;
            }
            if (J(fragment)) {
                this.F = true;
            }
        }
        return f1VarG;
    }

    public final void a0(Fragment fragment) {
        ViewGroup viewGroupE = E(fragment);
        if (viewGroupE != null) {
            if (fragment.getPopExitAnim() + fragment.getPopEnterAnim() + fragment.getExitAnim() + fragment.getEnterAnim() > 0) {
                if (viewGroupE.getTag(R.id.visible_removing_fragment_view_tag) == null) {
                    viewGroupE.setTag(R.id.visible_removing_fragment_view_tag, fragment);
                }
                ((Fragment) viewGroupE.getTag(R.id.visible_removing_fragment_view_tag)).setPopDirection(fragment.getPopDirection());
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void b(i0 i0Var, g0 g0Var, Fragment fragment) {
        if (this.f2270v != null) {
            throw new IllegalStateException("Already attached");
        }
        this.f2270v = i0Var;
        this.w = g0Var;
        this.f2271x = fragment;
        CopyOnWriteArrayList copyOnWriteArrayList = this.f2263o;
        if (fragment != null) {
            copyOnWriteArrayList.add(new r0(fragment));
        } else if (i0Var instanceof c1) {
            copyOnWriteArrayList.add((c1) i0Var);
        }
        if (this.f2271x != null) {
            e0();
        }
        if (i0Var instanceof androidx.activity.q) {
            androidx.activity.q qVar = (androidx.activity.q) i0Var;
            androidx.activity.p onBackPressedDispatcher = qVar.getOnBackPressedDispatcher();
            this.f2255g = onBackPressedDispatcher;
            LifecycleOwner lifecycleOwner = qVar;
            if (fragment != null) {
                lifecycleOwner = fragment;
            }
            onBackPressedDispatcher.a(lifecycleOwner, this.f2256h);
        }
        int i6 = 0;
        if (fragment != null) {
            b1 b1Var = fragment.mFragmentManager.N;
            HashMap map = b1Var.f2056h;
            b1 b1Var2 = (b1) map.get(fragment.mWho);
            if (b1Var2 == null) {
                b1Var2 = new b1(b1Var.f2058j);
                map.put(fragment.mWho, b1Var2);
            }
            this.N = b1Var2;
        } else if (i0Var instanceof ViewModelStoreOwner) {
            this.N = (b1) new ViewModelProvider(((ViewModelStoreOwner) i0Var).getViewModelStore(), b1.f2054m).get(b1.class);
        } else {
            this.N = new b1(false);
        }
        b1 b1Var3 = this.N;
        b1Var3.f2060l = this.G || this.H;
        this.f2251c.f2107d = b1Var3;
        Object obj = this.f2270v;
        int i10 = 2;
        if ((obj instanceof h3.f) && fragment == null) {
            h3.d savedStateRegistry = ((h3.f) obj).getSavedStateRegistry();
            savedStateRegistry.c("android:support:fragments", new androidx.activity.c(2, this));
            Bundle bundleA = savedStateRegistry.a("android:support:fragments");
            if (bundleA != null) {
                U(bundleA);
            }
        }
        Object obj2 = this.f2270v;
        if (obj2 instanceof androidx.activity.result.i) {
            androidx.activity.result.h activityResultRegistry = ((androidx.activity.result.i) obj2).getActivityResultRegistry();
            String strQ = android.support.v4.media.e.q("FragmentManager:", fragment != null ? com.honeyspace.ui.common.parser.a.m(new StringBuilder(), fragment.mWho, PairAppsItem.DELIMITER_USER_ID) : "");
            this.B = activityResultRegistry.d(com.honeyspace.ui.common.parser.a.j(strQ, "StartActivityForResult"), new c.c(), new n0(i10, this));
            this.C = activityResultRegistry.d(com.honeyspace.ui.common.parser.a.j(strQ, "StartIntentSenderForResult"), new t0(), new n0(3, this));
            this.D = activityResultRegistry.d(com.honeyspace.ui.common.parser.a.j(strQ, "RequestPermissions"), new c.b(), new n0(i6, this));
        }
        Object obj3 = this.f2270v;
        if (obj3 instanceof o0.d) {
            ((o0.d) obj3).addOnConfigurationChangedListener(this.f2264p);
        }
        Object obj4 = this.f2270v;
        if (obj4 instanceof o0.e) {
            ((o0.e) obj4).addOnTrimMemoryListener(this.f2265q);
        }
        Object obj5 = this.f2270v;
        if (obj5 instanceof n0.p) {
            ((n0.p) obj5).addOnMultiWindowModeChangedListener(this.f2266r);
        }
        Object obj6 = this.f2270v;
        if (obj6 instanceof n0.q) {
            ((n0.q) obj6).addOnPictureInPictureModeChangedListener(this.f2267s);
        }
        Object obj7 = this.f2270v;
        if ((obj7 instanceof y0.k) && fragment == null) {
            ((y0.k) obj7).addMenuProvider(this.f2268t);
        }
    }

    public final void c(Fragment fragment) {
        if (I(2)) {
            Log.v("FragmentManager", "attach: " + fragment);
        }
        if (fragment.mDetached) {
            fragment.mDetached = false;
            if (fragment.mAdded) {
                return;
            }
            this.f2251c.a(fragment);
            if (I(2)) {
                Log.v("FragmentManager", "add from attach: " + fragment);
            }
            if (J(fragment)) {
                this.F = true;
            }
        }
    }

    public final void c0() {
        for (f1 f1Var : this.f2251c.d()) {
            Fragment fragment = f1Var.f2098c;
            if (fragment.mDeferStart) {
                if (this.f2250b) {
                    this.J = true;
                } else {
                    fragment.mDeferStart = false;
                    f1Var.j();
                }
            }
        }
    }

    public final a d() {
        return new a(this);
    }

    public final void d0(IllegalStateException illegalStateException) {
        Log.e("FragmentManager", illegalStateException.getMessage());
        Log.e("FragmentManager", "Activity state:");
        PrintWriter printWriter = new PrintWriter(new x0.b(1));
        i0 i0Var = this.f2270v;
        if (i0Var == null) {
            try {
                v(BinderChecker.LINE_PREFIX, null, printWriter, new String[0]);
                throw illegalStateException;
            } catch (Exception e3) {
                Log.e("FragmentManager", "Failed dumping state", e3);
                throw illegalStateException;
            }
        }
        try {
            ((c0) i0Var).f2063k.dump(BinderChecker.LINE_PREFIX, null, printWriter, new String[0]);
            throw illegalStateException;
        } catch (Exception e10) {
            Log.e("FragmentManager", "Failed dumping state", e10);
            throw illegalStateException;
        }
    }

    public final void e() {
        this.f2250b = false;
        this.L.clear();
        this.K.clear();
    }

    public final void e0() {
        synchronized (this.f2249a) {
            if (!this.f2249a.isEmpty()) {
                this.f2256h.b(true);
                return;
            }
            o0 o0Var = this.f2256h;
            ArrayList arrayList = this.f2252d;
            o0Var.b((arrayList != null ? arrayList.size() : 0) > 0 && L(this.f2271x));
        }
    }

    public final HashSet f() {
        HashSet hashSet = new HashSet();
        Iterator it = this.f2251c.d().iterator();
        while (it.hasNext()) {
            ViewGroup viewGroup = ((f1) it.next()).f2098c.mContainer;
            if (viewGroup != null) {
                hashSet.add(v1.f(viewGroup, G()));
            }
        }
        return hashSet;
    }

    public final f1 g(Fragment fragment) {
        String str = fragment.mWho;
        g1 g1Var = this.f2251c;
        f1 f1Var = (f1) g1Var.f2105b.get(str);
        if (f1Var != null) {
            return f1Var;
        }
        f1 f1Var2 = new f1(this.f2262n, g1Var, fragment);
        f1Var2.k(this.f2270v.f2125h.getClassLoader());
        f1Var2.f2100e = this.f2269u;
        return f1Var2;
    }

    public final void h(Fragment fragment) {
        if (I(2)) {
            Log.v("FragmentManager", "detach: " + fragment);
        }
        if (fragment.mDetached) {
            return;
        }
        fragment.mDetached = true;
        if (fragment.mAdded) {
            if (I(2)) {
                Log.v("FragmentManager", "remove from detach: " + fragment);
            }
            g1 g1Var = this.f2251c;
            synchronized (g1Var.f2104a) {
                g1Var.f2104a.remove(fragment);
            }
            fragment.mAdded = false;
            if (J(fragment)) {
                this.F = true;
            }
            a0(fragment);
        }
    }

    public final void i(boolean z2, Configuration configuration) {
        if (z2 && (this.f2270v instanceof o0.d)) {
            d0(new IllegalStateException("Do not call dispatchConfigurationChanged() on host. Host implements OnConfigurationChangedProvider and automatically dispatches configuration changes to fragments."));
            throw null;
        }
        for (Fragment fragment : this.f2251c.f()) {
            if (fragment != null) {
                fragment.performConfigurationChanged(configuration);
                if (z2) {
                    fragment.mChildFragmentManager.i(true, configuration);
                }
            }
        }
    }

    public final boolean j(MenuItem menuItem) {
        if (this.f2269u < 1) {
            return false;
        }
        for (Fragment fragment : this.f2251c.f()) {
            if (fragment != null && fragment.performContextItemSelected(menuItem)) {
                return true;
            }
        }
        return false;
    }

    public final boolean k(Menu menu, MenuInflater menuInflater) {
        if (this.f2269u < 1) {
            return false;
        }
        ArrayList arrayList = null;
        boolean z2 = false;
        for (Fragment fragment : this.f2251c.f()) {
            if (fragment != null && fragment.isMenuVisible() && fragment.performCreateOptionsMenu(menu, menuInflater)) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                arrayList.add(fragment);
                z2 = true;
            }
        }
        if (this.f2253e != null) {
            for (int i6 = 0; i6 < this.f2253e.size(); i6++) {
                Fragment fragment2 = (Fragment) this.f2253e.get(i6);
                if (arrayList == null || !arrayList.contains(fragment2)) {
                    fragment2.onDestroyOptionsMenu();
                }
            }
        }
        this.f2253e = arrayList;
        return z2;
    }

    public final void l() {
        boolean zIsChangingConfigurations = true;
        this.I = true;
        y(true);
        Iterator it = f().iterator();
        while (it.hasNext()) {
            ((v1) it.next()).e();
        }
        i0 i0Var = this.f2270v;
        boolean z2 = i0Var instanceof ViewModelStoreOwner;
        g1 g1Var = this.f2251c;
        if (z2) {
            zIsChangingConfigurations = g1Var.f2107d.f2059k;
        } else {
            Context context = i0Var.f2125h;
            if (context instanceof Activity) {
                zIsChangingConfigurations = true ^ ((Activity) context).isChangingConfigurations();
            }
        }
        if (zIsChangingConfigurations) {
            Iterator it2 = this.f2258j.values().iterator();
            while (it2.hasNext()) {
                for (String str : ((c) it2.next()).f2061e) {
                    b1 b1Var = g1Var.f2107d;
                    b1Var.getClass();
                    if (I(3)) {
                        Log.d("FragmentManager", "Clearing non-config state for saved state of Fragment " + str);
                    }
                    b1Var.c(str);
                }
            }
        }
        u(-1);
        Object obj = this.f2270v;
        if (obj instanceof o0.e) {
            ((o0.e) obj).removeOnTrimMemoryListener(this.f2265q);
        }
        Object obj2 = this.f2270v;
        if (obj2 instanceof o0.d) {
            ((o0.d) obj2).removeOnConfigurationChangedListener(this.f2264p);
        }
        Object obj3 = this.f2270v;
        if (obj3 instanceof n0.p) {
            ((n0.p) obj3).removeOnMultiWindowModeChangedListener(this.f2266r);
        }
        Object obj4 = this.f2270v;
        if (obj4 instanceof n0.q) {
            ((n0.q) obj4).removeOnPictureInPictureModeChangedListener(this.f2267s);
        }
        Object obj5 = this.f2270v;
        if (obj5 instanceof y0.k) {
            ((y0.k) obj5).removeMenuProvider(this.f2268t);
        }
        this.f2270v = null;
        this.w = null;
        this.f2271x = null;
        if (this.f2255g != null) {
            Iterator it3 = this.f2256h.f654b.iterator();
            while (it3.hasNext()) {
                ((androidx.activity.a) it3.next()).cancel();
            }
            this.f2255g = null;
        }
        androidx.activity.result.e eVar = this.B;
        if (eVar != null) {
            eVar.b();
            this.C.b();
            this.D.b();
        }
    }

    public final void m(boolean z2) {
        if (z2 && (this.f2270v instanceof o0.e)) {
            d0(new IllegalStateException("Do not call dispatchLowMemory() on host. Host implements OnTrimMemoryProvider and automatically dispatches low memory callbacks to fragments."));
            throw null;
        }
        for (Fragment fragment : this.f2251c.f()) {
            if (fragment != null) {
                fragment.performLowMemory();
                if (z2) {
                    fragment.mChildFragmentManager.m(true);
                }
            }
        }
    }

    public final void n(boolean z2, boolean z3) {
        if (z3 && (this.f2270v instanceof n0.p)) {
            d0(new IllegalStateException("Do not call dispatchMultiWindowModeChanged() on host. Host implements OnMultiWindowModeChangedProvider and automatically dispatches multi-window mode changes to fragments."));
            throw null;
        }
        for (Fragment fragment : this.f2251c.f()) {
            if (fragment != null) {
                fragment.performMultiWindowModeChanged(z2);
                if (z3) {
                    fragment.mChildFragmentManager.n(z2, true);
                }
            }
        }
    }

    public final void o() {
        for (Fragment fragment : this.f2251c.e()) {
            if (fragment != null) {
                fragment.onHiddenChanged(fragment.isHidden());
                fragment.mChildFragmentManager.o();
            }
        }
    }

    public final boolean p(MenuItem menuItem) {
        if (this.f2269u < 1) {
            return false;
        }
        for (Fragment fragment : this.f2251c.f()) {
            if (fragment != null && fragment.performOptionsItemSelected(menuItem)) {
                return true;
            }
        }
        return false;
    }

    public final void q(Menu menu) {
        if (this.f2269u < 1) {
            return;
        }
        for (Fragment fragment : this.f2251c.f()) {
            if (fragment != null) {
                fragment.performOptionsMenuClosed(menu);
            }
        }
    }

    public final void r(Fragment fragment) {
        if (fragment == null || !fragment.equals(B(fragment.mWho))) {
            return;
        }
        fragment.performPrimaryNavigationFragmentChanged();
    }

    public final void s(boolean z2, boolean z3) {
        if (z3 && (this.f2270v instanceof n0.q)) {
            d0(new IllegalStateException("Do not call dispatchPictureInPictureModeChanged() on host. Host implements OnPictureInPictureModeChangedProvider and automatically dispatches picture-in-picture mode changes to fragments."));
            throw null;
        }
        for (Fragment fragment : this.f2251c.f()) {
            if (fragment != null) {
                fragment.performPictureInPictureModeChanged(z2);
                if (z3) {
                    fragment.mChildFragmentManager.s(z2, true);
                }
            }
        }
    }

    public final boolean t(Menu menu) {
        boolean z2 = false;
        if (this.f2269u < 1) {
            return false;
        }
        for (Fragment fragment : this.f2251c.f()) {
            if (fragment != null && fragment.isMenuVisible() && fragment.performPrepareOptionsMenu(menu)) {
                z2 = true;
            }
        }
        return z2;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder(128);
        sb2.append("FragmentManager{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        sb2.append(" in ");
        Fragment fragment = this.f2271x;
        if (fragment != null) {
            sb2.append(fragment.getClass().getSimpleName());
            sb2.append("{");
            sb2.append(Integer.toHexString(System.identityHashCode(this.f2271x)));
            sb2.append("}");
        } else {
            i0 i0Var = this.f2270v;
            if (i0Var != null) {
                sb2.append(i0Var.getClass().getSimpleName());
                sb2.append("{");
                sb2.append(Integer.toHexString(System.identityHashCode(this.f2270v)));
                sb2.append("}");
            } else {
                sb2.append("null");
            }
        }
        sb2.append("}}");
        return sb2.toString();
    }

    public final void u(int i6) {
        try {
            this.f2250b = true;
            for (f1 f1Var : this.f2251c.f2105b.values()) {
                if (f1Var != null) {
                    f1Var.f2100e = i6;
                }
            }
            M(i6, false);
            Iterator it = f().iterator();
            while (it.hasNext()) {
                ((v1) it.next()).e();
            }
            this.f2250b = false;
            y(true);
        } catch (Throwable th2) {
            this.f2250b = false;
            throw th2;
        }
    }

    public final void v(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        int size;
        int size2;
        String strJ = com.honeyspace.ui.common.parser.a.j(str, "    ");
        g1 g1Var = this.f2251c;
        g1Var.getClass();
        String str2 = str + "    ";
        HashMap map = g1Var.f2105b;
        if (!map.isEmpty()) {
            printWriter.print(str);
            printWriter.println("Active Fragments:");
            for (f1 f1Var : map.values()) {
                printWriter.print(str);
                if (f1Var != null) {
                    Fragment fragment = f1Var.f2098c;
                    printWriter.println(fragment);
                    fragment.dump(str2, fileDescriptor, printWriter, strArr);
                } else {
                    printWriter.println("null");
                }
            }
        }
        ArrayList arrayList = g1Var.f2104a;
        int size3 = arrayList.size();
        if (size3 > 0) {
            printWriter.print(str);
            printWriter.println("Added Fragments:");
            for (int i6 = 0; i6 < size3; i6++) {
                Fragment fragment2 = (Fragment) arrayList.get(i6);
                printWriter.print(str);
                printWriter.print("  #");
                printWriter.print(i6);
                printWriter.print(": ");
                printWriter.println(fragment2.toString());
            }
        }
        ArrayList arrayList2 = this.f2253e;
        if (arrayList2 != null && (size2 = arrayList2.size()) > 0) {
            printWriter.print(str);
            printWriter.println("Fragments Created Menus:");
            for (int i10 = 0; i10 < size2; i10++) {
                Fragment fragment3 = (Fragment) this.f2253e.get(i10);
                printWriter.print(str);
                printWriter.print("  #");
                printWriter.print(i10);
                printWriter.print(": ");
                printWriter.println(fragment3.toString());
            }
        }
        ArrayList arrayList3 = this.f2252d;
        if (arrayList3 != null && (size = arrayList3.size()) > 0) {
            printWriter.print(str);
            printWriter.println("Back Stack:");
            for (int i11 = 0; i11 < size; i11++) {
                a aVar = (a) this.f2252d.get(i11);
                printWriter.print(str);
                printWriter.print("  #");
                printWriter.print(i11);
                printWriter.print(": ");
                printWriter.println(aVar.toString());
                aVar.i(strJ, printWriter, true);
            }
        }
        printWriter.print(str);
        printWriter.println("Back Stack Index: " + this.f2257i.get());
        synchronized (this.f2249a) {
            int size4 = this.f2249a.size();
            if (size4 > 0) {
                printWriter.print(str);
                printWriter.println("Pending Actions:");
                for (int i12 = 0; i12 < size4; i12++) {
                    Object obj = (v0) this.f2249a.get(i12);
                    printWriter.print(str);
                    printWriter.print("  #");
                    printWriter.print(i12);
                    printWriter.print(": ");
                    printWriter.println(obj);
                }
            }
        }
        printWriter.print(str);
        printWriter.println("FragmentManager misc state:");
        printWriter.print(str);
        printWriter.print("  mHost=");
        printWriter.println(this.f2270v);
        printWriter.print(str);
        printWriter.print("  mContainer=");
        printWriter.println(this.w);
        if (this.f2271x != null) {
            printWriter.print(str);
            printWriter.print("  mParent=");
            printWriter.println(this.f2271x);
        }
        printWriter.print(str);
        printWriter.print("  mCurState=");
        printWriter.print(this.f2269u);
        printWriter.print(" mStateSaved=");
        printWriter.print(this.G);
        printWriter.print(" mStopped=");
        printWriter.print(this.H);
        printWriter.print(" mDestroyed=");
        printWriter.println(this.I);
        if (this.F) {
            printWriter.print(str);
            printWriter.print("  mNeedMenuInvalidate=");
            printWriter.println(this.F);
        }
    }

    public final void w(v0 v0Var, boolean z2) {
        if (!z2) {
            if (this.f2270v == null) {
                if (!this.I) {
                    throw new IllegalStateException("FragmentManager has not been attached to a host.");
                }
                throw new IllegalStateException("FragmentManager has been destroyed");
            }
            if (this.G || this.H) {
                throw new IllegalStateException("Can not perform this action after onSaveInstanceState");
            }
        }
        synchronized (this.f2249a) {
            if (this.f2270v == null) {
                if (!z2) {
                    throw new IllegalStateException("Activity has been destroyed");
                }
            } else {
                this.f2249a.add(v0Var);
                W();
            }
        }
    }

    public final void x(boolean z2) {
        if (this.f2250b) {
            throw new IllegalStateException("FragmentManager is already executing transactions");
        }
        if (this.f2270v == null) {
            if (!this.I) {
                throw new IllegalStateException("FragmentManager has not been attached to a host.");
            }
            throw new IllegalStateException("FragmentManager has been destroyed");
        }
        if (Looper.myLooper() != this.f2270v.f2126i.getLooper()) {
            throw new IllegalStateException("Must be called from main thread of fragment host");
        }
        if (!z2) {
            if (this.G || this.H) {
                throw new IllegalStateException("Can not perform this action after onSaveInstanceState");
            }
        }
        if (this.K == null) {
            this.K = new ArrayList();
            this.L = new ArrayList();
        }
    }

    public final boolean y(boolean z2) {
        boolean zA;
        x(z2);
        boolean z3 = false;
        while (true) {
            ArrayList arrayList = this.K;
            ArrayList arrayList2 = this.L;
            synchronized (this.f2249a) {
                if (this.f2249a.isEmpty()) {
                    zA = false;
                } else {
                    try {
                        int size = this.f2249a.size();
                        zA = false;
                        for (int i6 = 0; i6 < size; i6++) {
                            zA |= ((v0) this.f2249a.get(i6)).a(arrayList, arrayList2);
                        }
                        this.f2249a.clear();
                        this.f2270v.f2126i.removeCallbacks(this.O);
                    } catch (Throwable th2) {
                        this.f2249a.clear();
                        this.f2270v.f2126i.removeCallbacks(this.O);
                        throw th2;
                    }
                }
            }
            if (!zA) {
                break;
            }
            z3 = true;
            this.f2250b = true;
            try {
                T(this.K, this.L);
                e();
            } catch (Throwable th3) {
                e();
                throw th3;
            }
        }
        e0();
        if (this.J) {
            this.J = false;
            c0();
        }
        this.f2251c.f2105b.values().removeAll(Collections.singleton(null));
        return z3;
    }

    public final void z(v0 v0Var, boolean z2) {
        if (z2 && (this.f2270v == null || this.I)) {
            return;
        }
        x(z2);
        if (v0Var.a(this.K, this.L)) {
            this.f2250b = true;
            try {
                T(this.K, this.L);
                e();
            } catch (Throwable th2) {
                e();
                throw th2;
            }
        }
        e0();
        if (this.J) {
            this.J = false;
            c0();
        }
        this.f2251c.f2105b.values().removeAll(Collections.singleton(null));
    }
}
