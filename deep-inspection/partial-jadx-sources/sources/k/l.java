package k;

import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.Log;
import android.util.SparseArray;
import android.view.KeyCharacterMap;
import android.view.KeyEvent;
import android.view.MenuItem;
import android.view.SubMenu;
import android.view.View;
import android.view.ViewConfiguration;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import y0.a1;

/* JADX INFO: loaded from: classes.dex */
public class l implements t0.a {

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final int[] f15919y = {1, 4, 5, 3, 2, 0};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f15920a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Resources f15921b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f15922c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f15923d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j f15924e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayList f15925f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final ArrayList f15926g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f15927h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f15928i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ArrayList f15929j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f15930k;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public CharSequence f15932m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Drawable f15933n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View f15934o;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public n f15941v;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f15942x;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f15931l = 0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f15935p = false;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f15936q = false;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f15937r = false;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f15938s = false;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ArrayList f15939t = new ArrayList();

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final CopyOnWriteArrayList f15940u = new CopyOnWriteArrayList();
    public boolean w = false;

    public l(Context context) {
        boolean z2 = false;
        this.f15920a = context;
        Resources resources = context.getResources();
        this.f15921b = resources;
        this.f15925f = new ArrayList();
        this.f15926g = new ArrayList();
        this.f15927h = true;
        this.f15928i = new ArrayList();
        this.f15929j = new ArrayList();
        this.f15930k = true;
        if (resources.getConfiguration().keyboard != 1 && a1.b(ViewConfiguration.get(context))) {
            z2 = true;
        }
        this.f15923d = z2;
    }

    public final n a(int i6, int i10, int i11, CharSequence charSequence) {
        int i12;
        int i13 = ((-65536) & i11) >> 16;
        if (i13 < 0 || i13 >= 6) {
            throw new IllegalArgumentException("order does not contain a valid category.");
        }
        int i14 = (f15919y[i13] << 16) | (65535 & i11);
        n nVar = new n(this, i6, i10, i11, i14, charSequence, this.f15931l);
        ArrayList arrayList = this.f15925f;
        int size = arrayList.size();
        do {
            size--;
            if (size < 0) {
                i12 = 0;
            }
            arrayList.add(i12, nVar);
            p(true);
            return nVar;
        } while (((n) arrayList.get(size)).f15949d > i14);
        i12 = size + 1;
        arrayList.add(i12, nVar);
        p(true);
        return nVar;
    }

    @Override // android.view.Menu
    public final MenuItem add(CharSequence charSequence) {
        return a(0, 0, 0, charSequence);
    }

    @Override // android.view.Menu
    public final int addIntentOptions(int i6, int i10, int i11, ComponentName componentName, Intent[] intentArr, Intent intent, int i12, MenuItem[] menuItemArr) {
        int i13;
        PackageManager packageManager = this.f15920a.getPackageManager();
        List<ResolveInfo> listQueryIntentActivityOptions = packageManager.queryIntentActivityOptions(componentName, intentArr, intent, 0);
        int size = listQueryIntentActivityOptions != null ? listQueryIntentActivityOptions.size() : 0;
        if ((i12 & 1) == 0) {
            removeGroup(i6);
        }
        for (int i14 = 0; i14 < size; i14++) {
            ResolveInfo resolveInfo = listQueryIntentActivityOptions.get(i14);
            int i15 = resolveInfo.specificIndex;
            Intent intent2 = new Intent(i15 < 0 ? intent : intentArr[i15]);
            ActivityInfo activityInfo = resolveInfo.activityInfo;
            intent2.setComponent(new ComponentName(activityInfo.applicationInfo.packageName, activityInfo.name));
            n nVarA = a(i6, i10, i11, resolveInfo.loadLabel(packageManager));
            nVarA.setIcon(resolveInfo.loadIcon(packageManager));
            nVarA.f15952g = intent2;
            if (menuItemArr != null && (i13 = resolveInfo.specificIndex) >= 0) {
                menuItemArr[i13] = nVarA;
            }
        }
        return size;
    }

    @Override // android.view.Menu
    public final SubMenu addSubMenu(CharSequence charSequence) {
        return addSubMenu(0, 0, 0, charSequence);
    }

    public final void b(z zVar, Context context) {
        this.f15940u.add(new WeakReference(zVar));
        zVar.i(context, this);
        this.f15930k = true;
    }

    public final void c(boolean z2) {
        if (this.f15938s) {
            return;
        }
        this.f15938s = true;
        CopyOnWriteArrayList<WeakReference> copyOnWriteArrayList = this.f15940u;
        for (WeakReference weakReference : copyOnWriteArrayList) {
            z zVar = (z) weakReference.get();
            if (zVar == null) {
                copyOnWriteArrayList.remove(weakReference);
            } else {
                zVar.b(this, z2);
            }
        }
        this.f15938s = false;
    }

    @Override // android.view.Menu
    public final void clear() {
        n nVar = this.f15941v;
        if (nVar != null) {
            d(nVar);
        }
        this.f15925f.clear();
        p(true);
    }

    public final void clearHeader() {
        this.f15933n = null;
        this.f15932m = null;
        this.f15934o = null;
        p(false);
    }

    @Override // android.view.Menu
    public final void close() {
        c(true);
    }

    public boolean d(n nVar) {
        CopyOnWriteArrayList<WeakReference> copyOnWriteArrayList = this.f15940u;
        boolean zE = false;
        if (!copyOnWriteArrayList.isEmpty() && this.f15941v == nVar) {
            w();
            for (WeakReference weakReference : copyOnWriteArrayList) {
                z zVar = (z) weakReference.get();
                if (zVar != null) {
                    zE = zVar.e(nVar);
                    if (zE) {
                        break;
                    }
                } else {
                    copyOnWriteArrayList.remove(weakReference);
                }
            }
            v();
            if (zE) {
                this.f15941v = null;
            }
        }
        return zE;
    }

    public boolean e(l lVar, MenuItem menuItem) {
        j jVar = this.f15924e;
        return jVar != null && jVar.h(lVar, menuItem);
    }

    public boolean f(n nVar) {
        CopyOnWriteArrayList<WeakReference> copyOnWriteArrayList = this.f15940u;
        boolean zC = false;
        if (copyOnWriteArrayList.isEmpty()) {
            return false;
        }
        w();
        for (WeakReference weakReference : copyOnWriteArrayList) {
            z zVar = (z) weakReference.get();
            if (zVar != null) {
                zC = zVar.c(nVar);
                if (zC) {
                    break;
                }
            } else {
                copyOnWriteArrayList.remove(weakReference);
            }
        }
        v();
        if (zC) {
            this.f15941v = nVar;
        }
        return zC;
    }

    @Override // android.view.Menu
    public final MenuItem findItem(int i6) {
        MenuItem menuItemFindItem;
        int size = size();
        for (int i10 = 0; i10 < size; i10++) {
            n nVar = (n) this.f15925f.get(i10);
            if (nVar.f15946a == i6) {
                return nVar;
            }
            if (nVar.hasSubMenu() && (menuItemFindItem = nVar.f15960o.findItem(i6)) != null) {
                return menuItemFindItem;
            }
        }
        return null;
    }

    public final n g(int i6, KeyEvent keyEvent) {
        ArrayList arrayList = this.f15939t;
        arrayList.clear();
        h(arrayList, i6, keyEvent);
        if (arrayList.isEmpty()) {
            return null;
        }
        int metaState = keyEvent.getMetaState();
        KeyCharacterMap.KeyData keyData = new KeyCharacterMap.KeyData();
        keyEvent.getKeyData(keyData);
        int size = arrayList.size();
        if (size == 1) {
            return (n) arrayList.get(0);
        }
        boolean zN = n();
        for (int i10 = 0; i10 < size; i10++) {
            n nVar = (n) arrayList.get(i10);
            char c3 = zN ? nVar.f15955j : nVar.f15953h;
            char[] cArr = keyData.meta;
            if ((c3 == cArr[0] && (metaState & 2) == 0) || ((c3 == cArr[2] && (metaState & 2) != 0) || (zN && c3 == '\b' && i6 == 67))) {
                return nVar;
            }
        }
        return null;
    }

    @Override // android.view.Menu
    public final MenuItem getItem(int i6) {
        return (MenuItem) this.f15925f.get(i6);
    }

    public final void h(ArrayList arrayList, int i6, KeyEvent keyEvent) {
        boolean zN = n();
        int modifiers = keyEvent.getModifiers();
        KeyCharacterMap.KeyData keyData = new KeyCharacterMap.KeyData();
        if (keyEvent.getKeyData(keyData) || i6 == 67) {
            ArrayList arrayList2 = this.f15925f;
            int size = arrayList2.size();
            for (int i10 = 0; i10 < size; i10++) {
                n nVar = (n) arrayList2.get(i10);
                if (nVar.hasSubMenu()) {
                    nVar.f15960o.h(arrayList, i6, keyEvent);
                }
                char c3 = zN ? nVar.f15955j : nVar.f15953h;
                if (((modifiers & 69647) == ((zN ? nVar.f15956k : nVar.f15954i) & 69647)) && c3 != 0) {
                    char[] cArr = keyData.meta;
                    if ((c3 == cArr[0] || c3 == cArr[2] || (zN && c3 == '\b' && i6 == 67)) && nVar.isEnabled()) {
                        arrayList.add(nVar);
                    }
                }
            }
        }
    }

    @Override // android.view.Menu
    public final boolean hasVisibleItems() {
        if (this.f15942x) {
            return true;
        }
        int size = size();
        for (int i6 = 0; i6 < size; i6++) {
            if (((n) this.f15925f.get(i6)).isVisible()) {
                return true;
            }
        }
        return false;
    }

    public final void i() {
        ArrayList arrayListL = l();
        if (this.f15930k) {
            CopyOnWriteArrayList<WeakReference> copyOnWriteArrayList = this.f15940u;
            boolean zF = false;
            for (WeakReference weakReference : copyOnWriteArrayList) {
                z zVar = (z) weakReference.get();
                if (zVar == null) {
                    copyOnWriteArrayList.remove(weakReference);
                } else {
                    zF |= zVar.f();
                }
            }
            ArrayList arrayList = this.f15928i;
            ArrayList arrayList2 = this.f15929j;
            if (zF) {
                arrayList.clear();
                arrayList2.clear();
                int size = arrayListL.size();
                for (int i6 = 0; i6 < size; i6++) {
                    n nVar = (n) arrayListL.get(i6);
                    if (nVar.f()) {
                        arrayList.add(nVar);
                    } else {
                        arrayList2.add(nVar);
                    }
                }
            } else {
                arrayList.clear();
                arrayList2.clear();
                arrayList2.addAll(l());
            }
            this.f15930k = false;
        }
    }

    @Override // android.view.Menu
    public final boolean isShortcutKey(int i6, KeyEvent keyEvent) {
        return g(i6, keyEvent) != null;
    }

    public String j() {
        return "android:menu:actionviewstates";
    }

    public l k() {
        return this;
    }

    public final ArrayList l() {
        boolean z2 = this.f15927h;
        ArrayList arrayList = this.f15926g;
        if (!z2) {
            return arrayList;
        }
        arrayList.clear();
        ArrayList arrayList2 = this.f15925f;
        int size = arrayList2.size();
        for (int i6 = 0; i6 < size; i6++) {
            n nVar = (n) arrayList2.get(i6);
            if (nVar.isVisible()) {
                arrayList.add(nVar);
            }
        }
        this.f15927h = false;
        this.f15930k = true;
        return arrayList;
    }

    public boolean m() {
        return this.w;
    }

    public boolean n() {
        return this.f15922c;
    }

    public boolean o() {
        return this.f15923d;
    }

    public final void p(boolean z2) {
        if (this.f15935p) {
            this.f15936q = true;
            if (z2) {
                this.f15937r = true;
                return;
            }
            return;
        }
        if (z2) {
            this.f15927h = true;
            this.f15930k = true;
        }
        CopyOnWriteArrayList<WeakReference> copyOnWriteArrayList = this.f15940u;
        if (copyOnWriteArrayList.isEmpty()) {
            return;
        }
        w();
        for (WeakReference weakReference : copyOnWriteArrayList) {
            z zVar = (z) weakReference.get();
            if (zVar == null) {
                copyOnWriteArrayList.remove(weakReference);
            } else {
                zVar.g();
            }
        }
        v();
    }

    @Override // android.view.Menu
    public final boolean performIdentifierAction(int i6, int i10) {
        return q(findItem(i6), null, i10);
    }

    @Override // android.view.Menu
    public final boolean performShortcut(int i6, KeyEvent keyEvent, int i10) {
        n nVarG = g(i6, keyEvent);
        boolean zQ = nVarG != null ? q(nVarG, null, i10) : false;
        if ((i10 & 2) != 0) {
            c(true);
        }
        return zQ;
    }

    /* JADX WARN: Code duplicated, block: B:25:0x0040  */
    /* JADX WARN: Code duplicated, block: B:32:0x0051  */
    /* JADX WARN: Code duplicated, block: B:35:0x0058  */
    /* JADX WARN: Code duplicated, block: B:37:0x005f  */
    /* JADX WARN: Code duplicated, block: B:38:0x0064  */
    /* JADX WARN: Code duplicated, block: B:45:0x0075  */
    /* JADX WARN: Code duplicated, block: B:47:0x0079  */
    /* JADX WARN: Code duplicated, block: B:50:0x0082  */
    /* JADX WARN: Code duplicated, block: B:53:0x0094  */
    /* JADX WARN: Code duplicated, block: B:57:0x00a7 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:58:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:62:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:69:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:75:0x00c9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:76:0x00cb A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:77:0x00c5 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:79:0x00b1 A[SYNTHETIC] */
    public final boolean q(MenuItem menuItem, z zVar, int i6) {
        o oVar;
        boolean zExpandActionView;
        o oVar2;
        boolean z2;
        f0 f0Var;
        CopyOnWriteArrayList<WeakReference> copyOnWriteArrayList;
        z zVar2;
        n nVar = (n) menuItem;
        boolean zD = false;
        if (nVar == null || !nVar.isEnabled()) {
            return false;
        }
        MenuItem.OnMenuItemClickListener onMenuItemClickListener = nVar.f15961p;
        if (onMenuItemClickListener == null || !onMenuItemClickListener.onMenuItemClick(nVar)) {
            l lVar = nVar.f15959n;
            if (lVar.e(lVar, nVar)) {
                zExpandActionView = true;
            } else {
                Intent intent = nVar.f15952g;
                if (intent != null) {
                    try {
                        lVar.f15920a.startActivity(intent);
                    } catch (ActivityNotFoundException e3) {
                        Log.e("MenuItemImpl", "Can't find activity to handle intent; ignoring", e3);
                        oVar = nVar.A;
                        if (oVar == null) {
                        }
                        zExpandActionView = false;
                        oVar2 = nVar.A;
                        if (oVar2 == null) {
                            z2 = false;
                        } else {
                            z2 = false;
                        }
                        if (nVar.e()) {
                            zExpandActionView |= nVar.expandActionView();
                            if (zExpandActionView) {
                                c(true);
                            }
                        } else if (nVar.hasSubMenu()) {
                            if ((i6 & 4) == 0) {
                                c(false);
                            }
                            if (!nVar.hasSubMenu()) {
                                f0 f0Var2 = new f0(this.f15920a, this, nVar);
                                nVar.f15960o = f0Var2;
                                f0Var2.setHeaderTitle(nVar.f15950e);
                            }
                            f0Var = nVar.f15960o;
                            if (z2) {
                                oVar2.f15972b.getClass();
                                oVar2.f15971a.onPrepareSubMenu(f0Var);
                            }
                            copyOnWriteArrayList = this.f15940u;
                            if (!copyOnWriteArrayList.isEmpty()) {
                                if (zVar != null) {
                                }
                                for (WeakReference weakReference : copyOnWriteArrayList) {
                                    zVar2 = (z) weakReference.get();
                                    if (zVar2 == null) {
                                        copyOnWriteArrayList.remove(weakReference);
                                    } else if (!zD) {
                                        zD = zVar2.d(f0Var);
                                    }
                                }
                            }
                            zExpandActionView |= zD;
                            if (!zExpandActionView) {
                                c(true);
                            }
                        } else {
                            if ((i6 & 4) == 0) {
                                c(false);
                            }
                            if (!nVar.hasSubMenu()) {
                                f0 f0Var3 = new f0(this.f15920a, this, nVar);
                                nVar.f15960o = f0Var3;
                                f0Var3.setHeaderTitle(nVar.f15950e);
                            }
                            f0Var = nVar.f15960o;
                            if (z2) {
                                oVar2.f15972b.getClass();
                                oVar2.f15971a.onPrepareSubMenu(f0Var);
                            }
                            copyOnWriteArrayList = this.f15940u;
                            if (!copyOnWriteArrayList.isEmpty()) {
                                zD = zVar != null ? zVar.d(f0Var) : false;
                                while (r8.hasNext()) {
                                    zVar2 = (z) weakReference.get();
                                    if (zVar2 == null) {
                                        copyOnWriteArrayList.remove(weakReference);
                                    } else if (!zD) {
                                        zD = zVar2.d(f0Var);
                                    }
                                }
                            }
                            zExpandActionView |= zD;
                            if (!zExpandActionView) {
                                c(true);
                            }
                        }
                        return zExpandActionView;
                    }
                    zExpandActionView = true;
                } else {
                    oVar = nVar.A;
                    if (oVar == null && oVar.f15971a.onPerformDefaultAction()) {
                        zExpandActionView = true;
                    } else {
                        zExpandActionView = false;
                    }
                }
            }
        } else {
            zExpandActionView = true;
        }
        oVar2 = nVar.A;
        if (oVar2 == null && oVar2.f15971a.hasSubMenu()) {
            z2 = true;
        } else {
            z2 = false;
        }
        if (nVar.e()) {
            zExpandActionView |= nVar.expandActionView();
            if (zExpandActionView) {
                c(true);
            }
        } else if (nVar.hasSubMenu() || z2) {
            if ((i6 & 4) == 0) {
                c(false);
            }
            if (!nVar.hasSubMenu()) {
                f0 f0Var4 = new f0(this.f15920a, this, nVar);
                nVar.f15960o = f0Var4;
                f0Var4.setHeaderTitle(nVar.f15950e);
            }
            f0Var = nVar.f15960o;
            if (z2) {
                oVar2.f15972b.getClass();
                oVar2.f15971a.onPrepareSubMenu(f0Var);
            }
            copyOnWriteArrayList = this.f15940u;
            if (!copyOnWriteArrayList.isEmpty()) {
                if (zVar != null) {
                }
                while (r8.hasNext()) {
                    zVar2 = (z) weakReference.get();
                    if (zVar2 == null) {
                        copyOnWriteArrayList.remove(weakReference);
                    } else if (!zD) {
                        zD = zVar2.d(f0Var);
                    }
                }
            }
            zExpandActionView |= zD;
            if (!zExpandActionView) {
                c(true);
            }
        } else if ((i6 & 1) == 0) {
            c(true);
        }
        return zExpandActionView;
    }

    public final void r(z zVar) {
        CopyOnWriteArrayList<WeakReference> copyOnWriteArrayList = this.f15940u;
        for (WeakReference weakReference : copyOnWriteArrayList) {
            z zVar2 = (z) weakReference.get();
            if (zVar2 == null || zVar2 == zVar) {
                copyOnWriteArrayList.remove(weakReference);
            }
        }
    }

    @Override // android.view.Menu
    public final void removeGroup(int i6) {
        ArrayList arrayList;
        int size = size();
        int i10 = 0;
        int i11 = 0;
        while (true) {
            arrayList = this.f15925f;
            if (i11 >= size) {
                i11 = -1;
                break;
            } else if (((n) arrayList.get(i11)).f15947b == i6) {
                break;
            } else {
                i11++;
            }
        }
        if (i11 >= 0) {
            int size2 = arrayList.size() - i11;
            while (true) {
                int i12 = i10 + 1;
                if (i10 >= size2 || ((n) arrayList.get(i11)).f15947b != i6) {
                    break;
                }
                if (i11 >= 0 && i11 < arrayList.size()) {
                    arrayList.remove(i11);
                }
                i10 = i12;
            }
            p(true);
        }
    }

    @Override // android.view.Menu
    public final void removeItem(int i6) {
        ArrayList arrayList;
        int size = size();
        int i10 = 0;
        while (true) {
            arrayList = this.f15925f;
            if (i10 >= size) {
                i10 = -1;
                break;
            } else if (((n) arrayList.get(i10)).f15946a == i6) {
                break;
            } else {
                i10++;
            }
        }
        if (i10 < 0 || i10 >= arrayList.size()) {
            return;
        }
        arrayList.remove(i10);
        p(true);
    }

    public final void s(Bundle bundle) {
        MenuItem menuItemFindItem;
        if (bundle == null) {
            return;
        }
        SparseArray<Parcelable> sparseParcelableArray = bundle.getSparseParcelableArray(j());
        int size = size();
        for (int i6 = 0; i6 < size; i6++) {
            MenuItem item = getItem(i6);
            View actionView = item.getActionView();
            if (actionView != null && actionView.getId() != -1) {
                actionView.restoreHierarchyState(sparseParcelableArray);
            }
            if (item.hasSubMenu()) {
                ((f0) item.getSubMenu()).s(bundle);
            }
        }
        int i10 = bundle.getInt("android:menu:expandedactionview");
        if (i10 <= 0 || (menuItemFindItem = findItem(i10)) == null) {
            return;
        }
        menuItemFindItem.expandActionView();
    }

    @Override // android.view.Menu
    public final void setGroupCheckable(int i6, boolean z2, boolean z3) {
        ArrayList arrayList = this.f15925f;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            n nVar = (n) arrayList.get(i10);
            if (nVar.f15947b == i6) {
                nVar.f15968x = (nVar.f15968x & (-5)) | (z3 ? 4 : 0);
                nVar.setCheckable(z2);
            }
        }
    }

    @Override // android.view.Menu
    public void setGroupDividerEnabled(boolean z2) {
        this.w = z2;
    }

    @Override // android.view.Menu
    public final void setGroupEnabled(int i6, boolean z2) {
        ArrayList arrayList = this.f15925f;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            n nVar = (n) arrayList.get(i10);
            if (nVar.f15947b == i6) {
                nVar.setEnabled(z2);
            }
        }
    }

    @Override // android.view.Menu
    public final void setGroupVisible(int i6, boolean z2) {
        ArrayList arrayList = this.f15925f;
        int size = arrayList.size();
        boolean z3 = false;
        for (int i10 = 0; i10 < size; i10++) {
            n nVar = (n) arrayList.get(i10);
            if (nVar.f15947b == i6) {
                int i11 = nVar.f15968x;
                int i12 = (i11 & (-9)) | (z2 ? 0 : 8);
                nVar.f15968x = i12;
                if (i11 != i12) {
                    z3 = true;
                }
            }
        }
        if (z3) {
            p(true);
        }
    }

    @Override // android.view.Menu
    public void setQwertyMode(boolean z2) {
        this.f15922c = z2;
        p(false);
    }

    @Override // android.view.Menu
    public final int size() {
        return this.f15925f.size();
    }

    public final void t(Bundle bundle) {
        int size = size();
        SparseArray<? extends Parcelable> sparseArray = null;
        for (int i6 = 0; i6 < size; i6++) {
            MenuItem item = getItem(i6);
            View actionView = item.getActionView();
            if (actionView != null && actionView.getId() != -1) {
                if (sparseArray == null) {
                    sparseArray = new SparseArray<>();
                }
                actionView.saveHierarchyState(sparseArray);
                if (item.isActionViewExpanded()) {
                    bundle.putInt("android:menu:expandedactionview", item.getItemId());
                }
            }
            if (item.hasSubMenu()) {
                ((f0) item.getSubMenu()).t(bundle);
            }
        }
        if (sparseArray != null) {
            bundle.putSparseParcelableArray(j(), sparseArray);
        }
    }

    public final void u(int i6, CharSequence charSequence, int i10, Drawable drawable, View view) {
        if (view != null) {
            this.f15934o = view;
            this.f15932m = null;
            this.f15933n = null;
        } else {
            if (i6 > 0) {
                this.f15932m = this.f15921b.getText(i6);
            } else if (charSequence != null) {
                this.f15932m = charSequence;
            }
            if (i10 > 0) {
                Object obj = n0.g.f17990a;
                this.f15933n = o0.b.b(this.f15920a, i10);
            } else if (drawable != null) {
                this.f15933n = drawable;
            }
            this.f15934o = null;
        }
        p(false);
    }

    public final void v() {
        this.f15935p = false;
        if (this.f15936q) {
            this.f15936q = false;
            p(this.f15937r);
        }
    }

    public final void w() {
        if (this.f15935p) {
            return;
        }
        this.f15935p = true;
        this.f15936q = false;
        this.f15937r = false;
    }

    @Override // android.view.Menu
    public final MenuItem add(int i6) {
        return a(0, 0, 0, this.f15921b.getString(i6));
    }

    @Override // android.view.Menu
    public final SubMenu addSubMenu(int i6) {
        return addSubMenu(0, 0, 0, this.f15921b.getString(i6));
    }

    @Override // android.view.Menu
    public final MenuItem add(int i6, int i10, int i11, CharSequence charSequence) {
        return a(i6, i10, i11, charSequence);
    }

    @Override // android.view.Menu
    public final SubMenu addSubMenu(int i6, int i10, int i11, CharSequence charSequence) {
        n nVarA = a(i6, i10, i11, charSequence);
        f0 f0Var = new f0(this.f15920a, this, nVarA);
        nVarA.f15960o = f0Var;
        f0Var.setHeaderTitle(nVarA.f15950e);
        return f0Var;
    }

    @Override // android.view.Menu
    public final MenuItem add(int i6, int i10, int i11, int i12) {
        return a(i6, i10, i11, this.f15921b.getString(i12));
    }

    @Override // android.view.Menu
    public final SubMenu addSubMenu(int i6, int i10, int i11, int i12) {
        return addSubMenu(i6, i10, i11, this.f15921b.getString(i12));
    }
}
