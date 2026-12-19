package androidx.fragment.app;

import android.util.Log;
import com.honeyspace.common.performance.BinderChecker;
import com.honeyspace.ui.common.universalswitch.UniversalSwitchEvent;
import java.io.PrintWriter;
import java.lang.reflect.Modifier;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class a extends i1 implements s0, v0 {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final x0 f2034q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f2035r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f2036s;

    public a(x0 x0Var) {
        x0Var.F();
        i0 i0Var = x0Var.f2270v;
        if (i0Var != null) {
            i0Var.f2125h.getClassLoader();
        }
        this.f2036s = -1;
        this.f2034q = x0Var;
    }

    @Override // androidx.fragment.app.v0
    public final boolean a(ArrayList arrayList, ArrayList arrayList2) {
        if (x0.I(2)) {
            Log.v("FragmentManager", "Run: " + this);
        }
        arrayList.add(this);
        arrayList2.add(Boolean.FALSE);
        if (!this.f2134g) {
            return true;
        }
        x0 x0Var = this.f2034q;
        if (x0Var.f2252d == null) {
            x0Var.f2252d = new ArrayList();
        }
        x0Var.f2252d.add(this);
        return true;
    }

    @Override // androidx.fragment.app.i1
    public final void c(int i6, Fragment fragment, String str, int i10) {
        String str2 = fragment.mPreviousWho;
        if (str2 != null) {
            n1.c.d(fragment, str2);
        }
        Class<?> cls = fragment.getClass();
        int modifiers = cls.getModifiers();
        if (cls.isAnonymousClass() || !Modifier.isPublic(modifiers) || (cls.isMemberClass() && !Modifier.isStatic(modifiers))) {
            throw new IllegalStateException("Fragment " + cls.getCanonicalName() + " must be a public static class to be  properly recreated from instance state.");
        }
        if (str != null) {
            String str3 = fragment.mTag;
            if (str3 != null && !str.equals(str3)) {
                throw new IllegalStateException("Can't change tag of fragment " + fragment + ": was " + fragment.mTag + " now " + str);
            }
            fragment.mTag = str;
        }
        if (i6 != 0) {
            if (i6 == -1) {
                throw new IllegalArgumentException("Can't add fragment " + fragment + " with tag " + str + " to container view with no id");
            }
            int i11 = fragment.mFragmentId;
            if (i11 != 0 && i11 != i6) {
                throw new IllegalStateException("Can't change container ID of fragment " + fragment + ": was " + fragment.mFragmentId + " now " + i6);
            }
            fragment.mFragmentId = i6;
            fragment.mContainerId = i6;
        }
        b(new h1(fragment, i10));
        fragment.mFragmentManager = this.f2034q;
    }

    public final void f(int i6) {
        if (this.f2134g) {
            if (x0.I(2)) {
                Log.v("FragmentManager", "Bump nesting in " + this + " by " + i6);
            }
            ArrayList arrayList = this.f2128a;
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                h1 h1Var = (h1) arrayList.get(i10);
                Fragment fragment = h1Var.f2113b;
                if (fragment != null) {
                    fragment.mBackStackNesting += i6;
                    if (x0.I(2)) {
                        Log.v("FragmentManager", "Bump nesting of " + h1Var.f2113b + " to " + h1Var.f2113b.mBackStackNesting);
                    }
                }
            }
        }
    }

    public final int g() {
        return h(false);
    }

    public final int h(boolean z2) {
        if (this.f2035r) {
            throw new IllegalStateException("commit already called");
        }
        if (x0.I(2)) {
            Log.v("FragmentManager", "Commit: " + this);
            PrintWriter printWriter = new PrintWriter(new x0.b(0));
            i(BinderChecker.LINE_PREFIX, printWriter, true);
            printWriter.close();
        }
        this.f2035r = true;
        boolean z3 = this.f2134g;
        x0 x0Var = this.f2034q;
        if (z3) {
            this.f2036s = x0Var.f2257i.getAndIncrement();
        } else {
            this.f2036s = -1;
        }
        x0Var.w(this, z2);
        return this.f2036s;
    }

    public final void i(String str, PrintWriter printWriter, boolean z2) {
        String str2;
        if (z2) {
            printWriter.print(str);
            printWriter.print("mName=");
            printWriter.print(this.f2136i);
            printWriter.print(" mIndex=");
            printWriter.print(this.f2036s);
            printWriter.print(" mCommitted=");
            printWriter.println(this.f2035r);
            if (this.f2133f != 0) {
                printWriter.print(str);
                printWriter.print("mTransition=#");
                printWriter.print(Integer.toHexString(this.f2133f));
            }
            if (this.f2129b != 0 || this.f2130c != 0) {
                printWriter.print(str);
                printWriter.print("mEnterAnim=#");
                printWriter.print(Integer.toHexString(this.f2129b));
                printWriter.print(" mExitAnim=#");
                printWriter.println(Integer.toHexString(this.f2130c));
            }
            if (this.f2131d != 0 || this.f2132e != 0) {
                printWriter.print(str);
                printWriter.print("mPopEnterAnim=#");
                printWriter.print(Integer.toHexString(this.f2131d));
                printWriter.print(" mPopExitAnim=#");
                printWriter.println(Integer.toHexString(this.f2132e));
            }
            if (this.f2137j != 0 || this.f2138k != null) {
                printWriter.print(str);
                printWriter.print("mBreadCrumbTitleRes=#");
                printWriter.print(Integer.toHexString(this.f2137j));
                printWriter.print(" mBreadCrumbTitleText=");
                printWriter.println(this.f2138k);
            }
            if (this.f2139l != 0 || this.f2140m != null) {
                printWriter.print(str);
                printWriter.print("mBreadCrumbShortTitleRes=#");
                printWriter.print(Integer.toHexString(this.f2139l));
                printWriter.print(" mBreadCrumbShortTitleText=");
                printWriter.println(this.f2140m);
            }
        }
        ArrayList arrayList = this.f2128a;
        if (arrayList.isEmpty()) {
            return;
        }
        printWriter.print(str);
        printWriter.println("Operations:");
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            h1 h1Var = (h1) arrayList.get(i6);
            switch (h1Var.f2112a) {
                case 0:
                    str2 = "NULL";
                    break;
                case 1:
                    str2 = "ADD";
                    break;
                case 2:
                    str2 = "REPLACE";
                    break;
                case 3:
                    str2 = UniversalSwitchEvent.ACTION_REMOVE;
                    break;
                case 4:
                    str2 = "HIDE";
                    break;
                case 5:
                    str2 = "SHOW";
                    break;
                case 6:
                    str2 = "DETACH";
                    break;
                case 7:
                    str2 = "ATTACH";
                    break;
                case 8:
                    str2 = "SET_PRIMARY_NAV";
                    break;
                case 9:
                    str2 = "UNSET_PRIMARY_NAV";
                    break;
                case 10:
                    str2 = "OP_SET_MAX_LIFECYCLE";
                    break;
                default:
                    str2 = "cmd=" + h1Var.f2112a;
                    break;
            }
            printWriter.print(str);
            printWriter.print("  Op #");
            printWriter.print(i6);
            printWriter.print(": ");
            printWriter.print(str2);
            printWriter.print(" ");
            printWriter.println(h1Var.f2113b);
            if (z2) {
                if (h1Var.f2115d != 0 || h1Var.f2116e != 0) {
                    printWriter.print(str);
                    printWriter.print("enterAnim=#");
                    printWriter.print(Integer.toHexString(h1Var.f2115d));
                    printWriter.print(" exitAnim=#");
                    printWriter.println(Integer.toHexString(h1Var.f2116e));
                }
                if (h1Var.f2117f != 0 || h1Var.f2118g != 0) {
                    printWriter.print(str);
                    printWriter.print("popEnterAnim=#");
                    printWriter.print(Integer.toHexString(h1Var.f2117f));
                    printWriter.print(" popExitAnim=#");
                    printWriter.println(Integer.toHexString(h1Var.f2118g));
                }
            }
        }
    }

    public final a j(Fragment fragment) {
        x0 x0Var;
        if (fragment == null || (x0Var = fragment.mFragmentManager) == null || x0Var == this.f2034q) {
            b(new h1(fragment, 8));
            return this;
        }
        throw new IllegalStateException("Cannot setPrimaryNavigation for Fragment attached to a different FragmentManager. Fragment " + fragment.toString() + " is already attached to a FragmentManager.");
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder(128);
        sb2.append("BackStackEntry{");
        sb2.append(Integer.toHexString(System.identityHashCode(this)));
        if (this.f2036s >= 0) {
            sb2.append(" #");
            sb2.append(this.f2036s);
        }
        if (this.f2136i != null) {
            sb2.append(" ");
            sb2.append(this.f2136i);
        }
        sb2.append("}");
        return sb2.toString();
    }
}
