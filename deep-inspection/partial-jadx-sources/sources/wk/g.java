package wk;

import android.content.Context;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.ArraySet;
import android.util.Log;
import android.util.SparseArray;
import com.honeyspace.common.utils.EncryptionUtils;
import com.samsung.android.cocktailbar.Cocktail;
import com.samsung.android.cocktailbar.CocktailBarManager;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class g implements f {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final boolean f25083f = hi.a.P0();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f25084a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public CocktailBarManager f25085b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public SparseArray f25086c = new SparseArray();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f25087d = new Object();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final v0.a f25088e = new v0.a(7);

    public g(Context context) {
        this.f25084a = context;
        if (hi.a.o0(context)) {
            e();
        }
    }

    public static void g(Iterator it, ArrayList arrayList, boolean z2) {
        boolean z3;
        while (it.hasNext()) {
            yj.b bVar = (yj.b) it.next();
            Iterator it2 = arrayList.iterator();
            while (true) {
                if (!it2.hasNext()) {
                    z3 = false;
                    break;
                }
                if (TextUtils.equals(EncryptionUtils.stringToHex(bVar.a()), (String) it2.next())) {
                    z3 = true;
                    break;
                }
            }
            if (z3 ^ z2) {
                it.remove();
            }
        }
    }

    public final void a() {
        Context context = this.f25084a;
        String string = Settings.System.getString(context.getContentResolver(), "restore_panel_list");
        StringBuilder sb2 = new StringBuilder("restored panel : ");
        sb2.append(string);
        String strV = zn.a.v(context);
        sb2.append(",enabled db : ");
        sb2.append(strV);
        Log.i("Edge.CocktailBarPanelInfoManager", "isEdgePanelEmpty  panel : " + sb2.toString());
        if (TextUtils.isEmpty(string)) {
            hi.a.g1(context);
            i();
            return;
        }
        ArrayList arrayList = new ArrayList();
        TextUtils.SimpleStringSplitter simpleStringSplitter = new TextUtils.SimpleStringSplitter(';');
        simpleStringSplitter.setString(string);
        while (simpleStringSplitter.hasNext()) {
            String next = simpleStringSplitter.next();
            Log.i("Edge.CocktailBarPanelInfoManager", "restore panel name  " + next);
            yj.b bVarB = b(next);
            if (bVarB != null) {
                bVarB.f26159q = true;
                arrayList.add(bVarB);
                Log.i("Edge.CocktailBarPanelInfoManager", "restore panel add to enable list  " + next);
            }
        }
        n(2, true, arrayList);
    }

    public final yj.b b(String str) {
        synchronized (this.f25087d) {
            ArrayList<yj.b> arrayList = (ArrayList) this.f25086c.get(1);
            if (arrayList != null) {
                for (yj.b bVar : arrayList) {
                    if (str.equals(bVar.a())) {
                        return bVar;
                    }
                }
            }
            return null;
        }
    }

    public final ArrayList c(int i6) {
        return new ArrayList(d(i6));
    }

    public final ArrayList d(int i6) {
        ArrayList arrayList;
        synchronized (this.f25087d) {
            arrayList = (ArrayList) this.f25086c.get(i6);
            if (arrayList == null) {
                arrayList = new ArrayList();
                this.f25086c.put(i6, arrayList);
            }
        }
        return arrayList;
    }

    public final void e() {
        synchronized (this.f25087d) {
            ArrayList arrayList = new ArrayList();
            this.f25086c = new SparseArray();
            p.b(this.f25084a);
            this.f25085b = CocktailBarManager.getInstance(this.f25084a);
            boolean z2 = !k(arrayList);
            int[] allCocktailIds = this.f25085b.getAllCocktailIds();
            if (allCocktailIds != null && allCocktailIds.length > 0) {
                l(allCocktailIds, arrayList);
                m(arrayList);
                if (z2) {
                    a();
                } else {
                    Log.i("Edge.CocktailBarPanelInfoManager", "panel not empty : " + zn.a.v(this.f25084a));
                    zn.a.g0(this.f25084a, null);
                }
                if (xj.a.f25724j) {
                    h(new ArrayList(Arrays.asList(this.f25084a.getResources().getStringArray(R.array.edge_panels_tablet_allow))), true);
                }
                if (!hi.a.j0()) {
                    h(new ArrayList(Arrays.asList(this.f25084a.getResources().getStringArray(R.array.edge_panels_multi_user_not_allowed))), false);
                }
                return;
            }
            String strV = zn.a.v(this.f25084a);
            Log.i("Edge.CocktailBarPanelInfoManager", "there is no any cocktail info. : " + strV);
            zn.a.g0(this.f25084a, strV);
            zn.a.b0(this.f25084a, "Test value");
        }
    }

    public final void f() {
        if (hi.a.m0()) {
            e();
            return;
        }
        Log.i("Edge.CocktailBarPanelInfoManager", "refresh: invalid requested on user " + hi.a.G0());
    }

    public final void h(ArrayList arrayList, boolean z2) {
        ArrayList arrayListD = d(1);
        ArrayList arrayListD2 = d(2);
        g(arrayListD.iterator(), arrayList, z2);
        g(arrayListD2.iterator(), arrayList, z2);
        n(1, false, arrayListD);
        n(2, true, arrayListD2);
    }

    public final void i() {
        ArrayList arrayList = new ArrayList();
        Iterator it = p.f25116a.iterator();
        while (it.hasNext()) {
            yj.b bVarB = b((String) it.next());
            if (bVarB != null) {
                bVarB.f26159q = true;
                arrayList.add(bVarB);
            }
        }
        n(2, true, arrayList);
    }

    public final void j() {
        ArrayList<yj.b> arrayList = (ArrayList) this.f25086c.get(2);
        if (arrayList == null) {
            return;
        }
        int[] iArr = new int[arrayList.size()];
        int i6 = 0;
        for (yj.b bVar : arrayList) {
            iArr[i6] = bVar.b();
            Log.i("Edge.CocktailBarPanelInfoManager", " enabled Cocktail Ids : " + bVar.b());
            i6++;
        }
        this.f25085b.setEnabledCocktailIds(iArr);
    }

    public final boolean k(ArrayList arrayList) {
        int[] enabledCocktailIds = this.f25085b.getEnabledCocktailIds();
        if (enabledCocktailIds == null || enabledCocktailIds.length <= 0) {
            return false;
        }
        for (int i6 : enabledCocktailIds) {
            arrayList.add(Integer.valueOf(i6));
        }
        return true;
    }

    public final void l(int[] iArr, ArrayList arrayList) {
        ArrayList<yj.b> arrayList2 = new ArrayList();
        ArraySet arraySet = new ArraySet();
        ArrayList arrayListD = d(1);
        ArrayList arrayListD2 = d(2);
        for (int i6 : iArr) {
            Cocktail cocktail = this.f25085b.getCocktail(i6);
            if (cocktail != null && cocktail.getProviderInfo().privateMode == null && (cocktail.getProviderInfo().category & 1) != 0) {
                yj.b bVar = new yj.b(this.f25084a, cocktail);
                if (bVar.g() == tm.a.A().d(this.f25084a)) {
                    if (arrayList.contains(Integer.valueOf(i6))) {
                        bVar.f26159q = true;
                        arrayListD2.add(bVar);
                    } else {
                        bVar.f26159q = false;
                    }
                    arrayListD.add(bVar);
                    bVar.j(p.a(bVar.a()));
                    if (bVar.c() == 160) {
                        arrayList2.add(bVar);
                    } else {
                        arraySet.add(bVar.f());
                    }
                }
            }
        }
        ArrayList arrayList3 = (ArrayList) this.f25086c.get(1);
        if (arrayList3 != null) {
            arrayList3.sort(this.f25088e);
        }
        if (arrayList2.isEmpty() || arraySet.isEmpty()) {
            return;
        }
        ArrayList arrayListD3 = d(1);
        for (yj.b bVar2 : arrayList2) {
            if (arraySet.contains(bVar2.f())) {
                arrayListD3.remove(bVar2);
                if (f25083f) {
                    Log.i("Edge.CocktailBarPanelInfoManager", "removeEdgeSinglePanelIfDuplicatedLocked " + bVar2.a());
                } else {
                    Log.i("Edge.CocktailBarPanelInfoManager", "removeEdgeSinglePanelIfDuplicatedLocked " + bVar2.f26149e);
                }
            }
        }
    }

    public final void m(ArrayList arrayList) {
        ArrayList<yj.b> arrayList2 = (ArrayList) this.f25086c.get(2);
        if (arrayList2 == null || arrayList2.isEmpty()) {
            return;
        }
        ArrayList arrayList3 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            int iIntValue = ((Integer) it.next()).intValue();
            for (yj.b bVar : arrayList2) {
                if (iIntValue == bVar.f26149e) {
                    arrayList3.add(bVar);
                    break;
                }
            }
        }
        this.f25086c.put(2, arrayList3);
    }

    public final void n(int i6, boolean z2, ArrayList arrayList) {
        synchronized (this.f25087d) {
            if (!arrayList.isEmpty()) {
                this.f25086c.put(i6, arrayList);
                if (z2) {
                    j();
                }
            }
        }
    }
}
