package t1;

import android.content.Context;
import android.os.Parcelable;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Filter;
import android.widget.Filterable;
import android.widget.SectionIndexer;
import androidx.picker.model.AppData$GroupAppDataBuilder;
import androidx.picker.widget.o;
import androidx.picker.widget.t;
import androidx.picker.widget.u;
import androidx.recyclerview.widget.k1;
import cn.n;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.StringTokenizer;
import v1.m;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends k1 implements Filterable, SectionIndexer, x1.a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int[] f22703k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Context f22704l;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public d f22706n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public t f22707o;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f22699e = new ArrayList();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f22700h = new ArrayList();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HashMap f22701i = new HashMap();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public String[] f22702j = new String[0];

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public String f22705m = "";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public d1.d f22708p = null;

    public c(Context context) {
        this.f22704l = context;
    }

    public static p2.f a(String str, ArrayList arrayList) {
        ArrayList arrayList2 = new ArrayList(n.u0(arrayList, 10));
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            arrayList2.add(((p2.d) it.next()).l());
        }
        AppData$GroupAppDataBuilder appData$GroupAppDataBuilder = new AppData$GroupAppDataBuilder(str);
        appData$GroupAppDataBuilder.f2326b = str;
        appData$GroupAppDataBuilder.f2327c = arrayList2;
        Parcelable.Creator<n2.c> creator = n2.c.CREATOR;
        String str2 = appData$GroupAppDataBuilder.f2325a;
        n2.c cVarG = e2.b.g(str2, 0, "");
        String str3 = appData$GroupAppDataBuilder.f2326b;
        if (str3 != null) {
            str2 = str3;
        }
        o2.b bVar = new o2.b(cVarG, str2, appData$GroupAppDataBuilder.f2327c);
        return new p2.f(bVar, String.valueOf(bVar.f18542c.size()));
    }

    public static View c(ViewGroup viewGroup, int i6) {
        return LayoutInflater.from(viewGroup.getContext()).inflate(i6, viewGroup, false);
    }

    public final ArrayList b(ArrayList arrayList, ArrayList arrayList2) {
        boolean zContains;
        Boolean bool;
        ArrayList arrayList3 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            p2.g gVar = (p2.g) it.next();
            Iterator it2 = gVar.c().iterator();
            while (true) {
                if (!it2.hasNext()) {
                    zContains = false;
                    break;
                }
                String str = (String) it2.next();
                String str2 = this.f22705m;
                if (!TextUtils.isEmpty(str)) {
                    StringTokenizer stringTokenizer = new StringTokenizer(str2.toLowerCase());
                    String strReplace = str.toLowerCase().trim().replace(" ", "");
                    while (true) {
                        if (!stringTokenizer.hasMoreTokens()) {
                            bool = Boolean.FALSE;
                            break;
                        }
                        if (strReplace.contains(stringTokenizer.nextToken())) {
                            bool = Boolean.TRUE;
                            break;
                        }
                        if (j2.a.a(strReplace, this.f22705m.trim().replace(" ", "")) > -1) {
                            bool = Boolean.TRUE;
                            break;
                        }
                    }
                } else {
                    bool = Boolean.FALSE;
                }
                if (bool.booleanValue()) {
                    zContains = true;
                    break;
                }
            }
            if (!zContains && (gVar.getKey() instanceof n2.c)) {
                zContains = arrayList2.contains((n2.c) gVar.getKey());
            }
            if (zContains) {
                arrayList3.add(gVar);
            }
        }
        return arrayList3;
    }

    @Override // androidx.recyclerview.widget.k1
    /* JADX INFO: renamed from: d, reason: merged with bridge method [inline-methods] */
    public final void onBindViewHolder(m mVar, int i6) {
        p2.h hVar = (p2.h) this.f22700h.get(i6);
        d dVar = this.f22706n;
        if (dVar != null) {
            u uVar = (u) dVar;
            if (uVar.f2775m != null && (hVar instanceof p2.c)) {
                mVar.f24213e.setOnClickListener(new o(uVar, hVar, 0, mVar));
            }
        }
        mVar.r(hVar);
        mVar.q(this);
    }

    @Override // androidx.recyclerview.widget.k1
    /* JADX INFO: renamed from: e, reason: merged with bridge method [inline-methods] */
    public final void onBindViewHolder(m mVar, int i6, List list) {
        if (list.isEmpty()) {
            super.onBindViewHolder(mVar, i6, list);
        } else {
            onBindViewHolder(mVar, i6);
        }
    }

    @Override // android.widget.Filterable
    public final Filter getFilter() {
        d1.d dVar = this.f22708p;
        if (dVar != null) {
            return dVar;
        }
        d1.d dVar2 = new d1.d(this);
        this.f22708p = dVar2;
        return dVar2;
    }

    @Override // androidx.recyclerview.widget.k1
    public final int getItemCount() {
        return this.f22700h.size();
    }

    @Override // androidx.recyclerview.widget.k1
    public final long getItemId(int i6) {
        return ((p2.h) this.f22700h.get(i6)).getKey().hashCode();
    }

    @Override // x1.a
    public final String getLogTag() {
        return "AppPickerViewAdapter";
    }

    @Override // android.widget.SectionIndexer
    public final int getPositionForSection(int i6) {
        Integer num;
        String[] strArr = this.f22702j;
        if (i6 < strArr.length && (num = (Integer) this.f22701i.get(strArr[i6])) != null) {
            return num.intValue();
        }
        return 0;
    }

    @Override // android.widget.SectionIndexer
    public final int getSectionForPosition(int i6) {
        int[] iArr = this.f22703k;
        if (i6 >= iArr.length) {
            return 0;
        }
        return iArr[i6];
    }

    @Override // android.widget.SectionIndexer
    public final Object[] getSections() {
        return this.f22702j;
    }
}
