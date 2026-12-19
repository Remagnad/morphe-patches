package q2;

import android.content.ComponentName;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.support.v4.media.n;
import androidx.picker.loader.select.AppDataSelectableItem;
import androidx.picker.loader.select.CategorySelectableItem;
import androidx.picker.loader.select.SelectableItem;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.FlowKt;
import l2.d;
import m2.e;
import nm.m;
import nm.o;
import p2.c;
import p2.f;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f20495a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final e f20496b;

    public b(d dVar, e eVar) {
        k.m(dVar, "dataLoader");
        k.m(eVar, "selectStateLoader");
        this.f20495a = dVar;
        this.f20496b = eVar;
    }

    public static f c(o2.b bVar) {
        k.m(bVar, "groupAppData");
        return new f(bVar, "");
    }

    public final c a(n2.d dVar) {
        String string;
        k.m(dVar, "appInfoData");
        n2.c cVarF = dVar.f();
        p2.b bVar = new p2.b(dVar, 1);
        l2.e eVar = (l2.e) this.f20495a;
        eVar.getClass();
        k.m(cVarF, "key");
        n nVar = eVar.f16683d;
        nVar.getClass();
        l2.b bVar2 = new l2.b(bVar, FlowKt.flowOn(FlowKt.flow(new l2.c(nVar, cVarF, null)), Dispatchers.getDefault()));
        e eVar2 = this.f20496b;
        eVar2.getClass();
        c cVar = new c(dVar, bVar2, new AppDataSelectableItem(dVar, new a2.c(9, eVar2, dVar.f())), 1, null);
        String label = dVar.getLabel();
        if (label == null) {
            eVar.getClass();
            Object value = eVar.f16682c.getValue();
            k.l(value, "<get-labelMap>(...)");
            Map map = (Map) value;
            Object obj = map.get(cVarF);
            if (obj == null) {
                k2.f fVar = eVar.f16681b;
                fVar.getClass();
                String str = cVarF.f18013h;
                boolean z2 = !dn.n.s0(str);
                int i6 = cVarF.f18014i;
                String str2 = cVarF.f18012e;
                if (z2) {
                    ComponentName componentName = new ComponentName(str2, str);
                    PackageManager packageManagerA = fVar.a(i6, str2);
                    try {
                        ActivityInfo activityInfo = packageManagerA.getActivityInfo(componentName, 0);
                        k.l(activityInfo, "pm.getActivityInfo(componentName, 0)");
                        string = activityInfo.loadLabel(packageManagerA).toString();
                    } catch (PackageManager.NameNotFoundException unused) {
                        x1.b.c(fVar, "can't find label for " + componentName);
                        string = "Unknown";
                    }
                } else {
                    PackageManager packageManagerA2 = fVar.a(i6, str2);
                    try {
                        ApplicationInfo applicationInfo = packageManagerA2.getApplicationInfo(str2, 0);
                        k.l(applicationInfo, "pm.getApplicationInfo(packageName, 0)");
                        CharSequence applicationLabel = packageManagerA2.getApplicationLabel(applicationInfo);
                        k.k(applicationLabel, "null cannot be cast to non-null type kotlin.String");
                        string = (String) applicationLabel;
                    } catch (PackageManager.NameNotFoundException unused2) {
                        x1.b.c(fVar, "can't find label for " + str2);
                        string = "Unknown";
                    }
                }
                x1.b.a(fVar, "getAppLabel key=" + str2 + ", value=" + string);
                map.put(cVarF, string);
                obj = string;
            }
            label = (String) obj;
        }
        cVar.setLabel(label);
        return cVar;
    }

    public final p2.e b(o2.a aVar, List list) {
        k.m(aVar, "appData");
        k.m(list, "viewDataList");
        ArrayList arrayList = new ArrayList();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            SelectableItem selectableItem = ((c) it.next()).f19583c;
            if (selectableItem != null) {
                arrayList.add(selectableItem);
            }
        }
        e eVar = this.f20496b;
        eVar.getClass();
        CategorySelectableItem categorySelectableItem = new CategorySelectableItem(arrayList, new a2.c(8, eVar, aVar));
        LinkedHashMap linkedHashMap = eVar.f17406c;
        n2.c cVar = aVar.f18536a;
        CategorySelectableItem categorySelectableItem2 = (CategorySelectableItem) linkedHashMap.get(cVar);
        if (categorySelectableItem2 != null) {
            categorySelectableItem2.dispose();
        }
        linkedHashMap.put(cVar, categorySelectableItem);
        return new p2.e(aVar, categorySelectableItem, m.X0(o.f18313e));
    }
}
