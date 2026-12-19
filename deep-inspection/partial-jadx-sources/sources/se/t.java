package se;

import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.taskScene.TaskSceneData;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ w f22534e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ee.b f22535h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(w wVar, ee.b bVar) {
        super(2);
        this.f22534e = wVar;
        this.f22535h = bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        List list = (List) obj;
        List<TaskSceneData> list2 = (List) obj2;
        gi.k.m(list, "requestedIds");
        gi.k.m(list2, "thumbnailData");
        w wVar = this.f22534e;
        ee.b bVar = wVar.f22548v;
        if (bVar == null) {
            gi.k.Z("taskData");
            throw null;
        }
        List list3 = bVar.f9705a;
        ArrayList arrayList = new ArrayList(cn.n.u0(list3, 10));
        Iterator it = list3.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((Task) it.next()).key.f4893id));
        }
        boolean zD = gi.k.d(arrayList, list);
        ee.b bVar2 = this.f22535h;
        if (zD) {
            LogTagBuildersKt.info(wVar, "setSceneData: tasks = " + bVar2.f9705a);
            wVar.u().getRecent().getValue();
            wVar.f22551z.setSceneData(list2, new s(wVar, 0), new s(wVar, 1));
        } else {
            List list4 = bVar2.f9705a;
            ArrayList arrayList2 = new ArrayList(cn.n.u0(list4, 10));
            Iterator it2 = list4.iterator();
            while (it2.hasNext()) {
                arrayList2.add(Integer.valueOf(((Task) it2.next()).key.f4893id));
            }
            LogTagBuildersKt.warn(wVar, "Skip to set sceneData : requestedIds = " + list + " != currentIds = " + arrayList + ", prevIds: " + arrayList2);
        }
        return mm.n.f17980a;
    }
}
