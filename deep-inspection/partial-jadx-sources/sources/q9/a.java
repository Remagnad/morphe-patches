package q9;

import android.app.prediction.AppTarget;
import c9.b;
import cn.n;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import f9.f;
import gi.k;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import nm.m;

/* JADX INFO: loaded from: classes.dex */
public final class a implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneySystemSource f20837e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final HoneyDataSource f20838h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final f f20839i;

    public a(HoneySystemSource honeySystemSource, HoneyDataSource honeyDataSource, f fVar) {
        k.m(honeySystemSource, "honeySystemSource");
        k.m(honeyDataSource, "honeyDataSource");
        k.m(fVar, "appGridManager");
        this.f20837e = honeySystemSource;
        this.f20838h = honeyDataSource;
        this.f20839i = fVar;
    }

    public final void a(ArrayList arrayList, int i6, List... listArr) {
        ArrayList<List> arrayList2 = new ArrayList();
        arrayList2.addAll(uh.a.P(Arrays.copyOf(listArr, listArr.length)));
        for (int i10 = 0; i10 < i6; i10++) {
            for (List list : arrayList2) {
                list.removeAll(arrayList);
                if (!list.isEmpty()) {
                    LogTagBuildersKt.debug(this, "selected index: " + arrayList.size() + " from " + arrayList2.indexOf(list));
                    arrayList.add(list.remove(0));
                    break;
                }
            }
        }
    }

    public final ArrayList b() {
        List<AppTarget> predictionData = this.f20837e.getPredictionDataSource().getPredictionData(0);
        ArrayList arrayList = new ArrayList(n.u0(predictionData, 10));
        for (AppTarget appTarget : predictionData) {
            b bVar = new b();
            String packageName = appTarget.getPackageName();
            k.l(packageName, "it.packageName");
            bVar.m(packageName);
            String className = appTarget.getClassName();
            k.l(className, "it.className");
            bVar.l(className);
            bVar.o(appTarget.getUser().semGetIdentifier());
            bVar.n();
            arrayList.add(bVar);
        }
        return m.X0(arrayList);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "SuggestAppDecor";
    }
}
