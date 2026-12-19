package b2;

import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import androidx.picker.model.AppData$CategoryAppDataBuilder;
import androidx.picker.model.AppData$GroupAppDataBuilder;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import nm.m;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final um.c f3631a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final um.c f3632b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final um.e f3633c;

    public e(um.c cVar, um.c cVar2, um.e eVar) {
        k.m(cVar, "createAppInfoViewDatas");
        k.m(cVar2, "createGroupTitleViewData");
        k.m(eVar, "createCategoryViewData");
        this.f3631a = cVar;
        this.f3632b = cVar2;
        this.f3633c = eVar;
    }

    public final ArrayList a(List list) {
        um.e eVar;
        um.c cVar;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof o2.a) {
                arrayList2.add(obj);
            }
        }
        ArrayList arrayList3 = new ArrayList();
        for (Object obj2 : list) {
            if (obj2 instanceof n2.d) {
                arrayList3.add(obj2);
            }
        }
        Iterator it = arrayList2.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            eVar = this.f3633c;
            cVar = this.f3631a;
            if (!zHasNext) {
                break;
            }
            o2.a aVar = (o2.a) it.next();
            List list2 = (List) cVar.invoke(aVar.f18539d);
            arrayList.addAll(m.P0(list2, uh.a.O(eVar.invoke(aVar, list2))));
        }
        if ((!arrayList2.isEmpty()) && (!arrayList3.isEmpty())) {
            AppData$CategoryAppDataBuilder appData$CategoryAppDataBuilder = new AppData$CategoryAppDataBuilder("");
            appData$CategoryAppDataBuilder.f2324d = arrayList3;
            Parcelable.Creator<n2.c> creator = n2.c.CREATOR;
            String str = appData$CategoryAppDataBuilder.f2321a;
            n2.c cVarG = e2.b.g(str, 0, "");
            Drawable drawable = appData$CategoryAppDataBuilder.f2322b;
            String str2 = appData$CategoryAppDataBuilder.f2323c;
            if (str2 != null) {
                str = str2;
            }
            o2.a aVar2 = new o2.a(cVarG, drawable, str, appData$CategoryAppDataBuilder.f2324d);
            List list3 = (List) cVar.invoke(aVar2.f18539d);
            arrayList.addAll(m.P0(list3, uh.a.O(eVar.invoke(aVar2, list3))));
        } else {
            arrayList.addAll((Collection) cVar.invoke(arrayList3));
        }
        return arrayList;
    }

    public final ArrayList b(List list) {
        List listW0;
        um.c cVar;
        k.m(list, "input");
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : list) {
            if (obj instanceof o2.b) {
                arrayList2.add(obj);
            }
        }
        Set setA1 = m.a1(arrayList2);
        if (setA1.isEmpty()) {
            listW0 = m.W0(list);
        } else {
            ArrayList arrayList3 = new ArrayList();
            for (Object obj2 : list) {
                if (!setA1.contains(obj2)) {
                    arrayList3.add(obj2);
                }
            }
            listW0 = arrayList3;
        }
        Iterator it = arrayList2.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            cVar = this.f3632b;
            if (!zHasNext) {
                break;
            }
            o2.b bVar = (o2.b) it.next();
            ArrayList arrayList4 = new ArrayList();
            arrayList4.add(cVar.invoke(bVar));
            arrayList4.addAll(a(bVar.f18542c));
            arrayList.addAll(arrayList4);
        }
        if ((!arrayList2.isEmpty()) && (!listW0.isEmpty())) {
            AppData$GroupAppDataBuilder appData$GroupAppDataBuilder = new AppData$GroupAppDataBuilder("");
            appData$GroupAppDataBuilder.f2327c = listW0;
            Parcelable.Creator<n2.c> creator = n2.c.CREATOR;
            String str = appData$GroupAppDataBuilder.f2325a;
            n2.c cVarG = e2.b.g(str, 0, "");
            String str2 = appData$GroupAppDataBuilder.f2326b;
            if (str2 != null) {
                str = str2;
            }
            o2.b bVar2 = new o2.b(cVarG, str, appData$GroupAppDataBuilder.f2327c);
            ArrayList arrayList5 = new ArrayList();
            arrayList5.add(cVar.invoke(bVar2));
            arrayList5.addAll(a(bVar2.f18542c));
            arrayList.addAll(arrayList5);
        } else {
            arrayList.addAll(a(listW0));
        }
        return arrayList;
    }
}
