package c;

import android.content.Intent;
import androidx.activity.i;
import cn.n;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import mm.f;
import n0.g;
import nm.p;
import nm.u;

/* JADX INFO: loaded from: classes.dex */
public final class b extends a {
    @Override // c.a
    public final Intent a(i iVar, Object obj) {
        String[] strArr = (String[]) obj;
        k.m(iVar, "context");
        k.m(strArr, "input");
        Intent intentPutExtra = new Intent("androidx.activity.result.contract.action.REQUEST_PERMISSIONS").putExtra("androidx.activity.result.contract.extra.PERMISSIONS", strArr);
        k.l(intentPutExtra, "Intent(ACTION_REQUEST_PE…EXTRA_PERMISSIONS, input)");
        return intentPutExtra;
    }

    @Override // c.a
    public final j4.c b(i iVar, Object obj) {
        boolean z2;
        String[] strArr = (String[]) obj;
        k.m(iVar, "context");
        k.m(strArr, "input");
        if (strArr.length == 0) {
            return new j4.c(1, p.f18314e);
        }
        int length = strArr.length;
        int i6 = 0;
        while (true) {
            if (i6 >= length) {
                z2 = true;
                break;
            }
            if (!(g.a(iVar, strArr[i6]) == 0)) {
                z2 = false;
                break;
            }
            i6++;
        }
        if (!z2) {
            return null;
        }
        int iQ = zn.a.Q(strArr.length);
        if (iQ < 16) {
            iQ = 16;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(iQ);
        for (String str : strArr) {
            linkedHashMap.put(str, Boolean.TRUE);
        }
        return new j4.c(1, linkedHashMap);
    }

    @Override // c.a
    public final Object c(Intent intent, int i6) {
        p pVar = p.f18314e;
        if (i6 != -1 || intent == null) {
            return pVar;
        }
        String[] stringArrayExtra = intent.getStringArrayExtra("androidx.activity.result.contract.extra.PERMISSIONS");
        int[] intArrayExtra = intent.getIntArrayExtra("androidx.activity.result.contract.extra.PERMISSION_GRANT_RESULTS");
        if (intArrayExtra == null || stringArrayExtra == null) {
            return pVar;
        }
        ArrayList arrayList = new ArrayList(intArrayExtra.length);
        for (int i10 : intArrayExtra) {
            arrayList.add(Boolean.valueOf(i10 == 0));
        }
        ArrayList arrayList2 = new ArrayList();
        for (String str : stringArrayExtra) {
            if (str != null) {
                arrayList2.add(str);
            }
        }
        Iterator it = arrayList2.iterator();
        Iterator it2 = arrayList.iterator();
        ArrayList arrayList3 = new ArrayList(Math.min(n.u0(arrayList2, 10), n.u0(arrayList, 10)));
        while (it.hasNext() && it2.hasNext()) {
            arrayList3.add(new f(it.next(), it2.next()));
        }
        return u.y0(arrayList3);
    }
}
