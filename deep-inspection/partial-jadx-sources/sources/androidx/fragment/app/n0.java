package androidx.fragment.app;

import android.content.Intent;
import android.util.Log;
import com.sec.android.app.launcher.search.SearchActivity;
import java.util.ArrayList;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class n0 implements androidx.activity.result.b, u0.c, aa.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f2174e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f2175h;

    public /* synthetic */ n0(int i6, Object obj) {
        this.f2174e = i6;
        this.f2175h = obj;
    }

    public void a(androidx.activity.result.a aVar) {
        int i6 = this.f2174e;
        Object obj = this.f2175h;
        switch (i6) {
            case 2:
                x0 x0Var = (x0) obj;
                u0 u0Var = (u0) x0Var.E.pollFirst();
                if (u0Var != null) {
                    g1 g1Var = x0Var.f2251c;
                    String str = u0Var.f2206e;
                    Fragment fragmentC = g1Var.c(str);
                    if (fragmentC != null) {
                        fragmentC.onActivityResult(u0Var.f2207h, aVar.f672e, aVar.f673h);
                    } else {
                        Log.w("FragmentManager", "Activity result delivered for unknown Fragment " + str);
                    }
                } else {
                    Log.w("FragmentManager", "No Activities were started for result for " + this);
                }
                break;
            default:
                x0 x0Var2 = (x0) obj;
                u0 u0Var2 = (u0) x0Var2.E.pollFirst();
                if (u0Var2 != null) {
                    g1 g1Var2 = x0Var2.f2251c;
                    String str2 = u0Var2.f2206e;
                    Fragment fragmentC2 = g1Var2.c(str2);
                    if (fragmentC2 != null) {
                        fragmentC2.onActivityResult(u0Var2.f2207h, aVar.f672e, aVar.f673h);
                    } else {
                        Log.w("FragmentManager", "Intent Sender result delivered for unknown Fragment " + str2);
                    }
                } else {
                    Log.w("FragmentManager", "No IntentSenders were started for " + this);
                }
                break;
        }
    }

    @Override // androidx.activity.result.b
    public void b(Object obj) {
        switch (this.f2174e) {
            case 0:
                Map map = (Map) obj;
                String[] strArr = (String[]) map.keySet().toArray(new String[0]);
                ArrayList arrayList = new ArrayList(map.values());
                int[] iArr = new int[arrayList.size()];
                for (int i6 = 0; i6 < arrayList.size(); i6++) {
                    iArr[i6] = ((Boolean) arrayList.get(i6)).booleanValue() ? 0 : -1;
                }
                x0 x0Var = (x0) this.f2175h;
                u0 u0Var = (u0) x0Var.E.pollFirst();
                if (u0Var == null) {
                    Log.w("FragmentManager", "No permissions were requested for " + this);
                } else {
                    g1 g1Var = x0Var.f2251c;
                    String str = u0Var.f2206e;
                    Fragment fragmentC = g1Var.c(str);
                    if (fragmentC == null) {
                        Log.w("FragmentManager", "Permission request result delivered for unknown Fragment " + str);
                    } else {
                        fragmentC.onRequestPermissionsResult(u0Var.f2207h, strArr, iArr);
                    }
                }
                break;
            case 1:
            default:
                a((androidx.activity.result.a) obj);
                break;
            case 2:
                a((androidx.activity.result.a) obj);
                break;
        }
    }

    public void c(Intent intent, um.c cVar) {
        int i6 = this.f2174e;
        Object obj = this.f2175h;
        switch (i6) {
            case 0:
                gi.k.m(intent, "intent");
                ((r9.n) obj).f21410e.startActivity(intent, cVar);
                break;
            default:
                gi.k.m(intent, "intent");
                SearchActivity searchActivity = (SearchActivity) obj;
                Log.i(searchActivity.f8180j, "searchLauncher: startActivity");
                searchActivity.f8183m = cVar;
                searchActivity.f8182l.a(intent);
                break;
        }
    }

    @Override // u0.c
    public void onCancel() {
        ((u1) this.f2175h).a();
    }

    public n0(Object obj) {
        this.f2174e = t.g.a().f22662b;
        this.f2175h = obj;
    }
}
