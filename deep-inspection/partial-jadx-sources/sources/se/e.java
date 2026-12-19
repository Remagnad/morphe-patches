package se;

import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.taskScene.TaskSceneData;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ j f22480e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ee.b f22481h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f22482i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(j jVar, ee.b bVar, int i6) {
        super(2);
        this.f22480e = jVar;
        this.f22481h = bVar;
        this.f22482i = i6;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        List list = (List) obj;
        List<TaskSceneData> list2 = (List) obj2;
        gi.k.m(list, "requestedIds");
        gi.k.m(list2, "thumbnailData");
        j jVar = this.f22480e;
        List list3 = jVar.D().f9705a;
        ArrayList arrayList = new ArrayList(cn.n.u0(list3, 10));
        Iterator it = list3.iterator();
        while (it.hasNext()) {
            arrayList.add(Integer.valueOf(((Task) it.next()).key.f4893id));
        }
        boolean zD = gi.k.d(arrayList, list);
        ee.b bVar = this.f22481h;
        if (zD) {
            LogTagBuildersKt.info(jVar, "loadThumbnail: tasks = " + bVar.f9705a + ", \n position = " + this.f22482i + ", taskView = " + jVar.f22502x + ", currentIds: " + arrayList + ", requestedIds: " + list);
            jVar.u().getRecent().getValue();
            jVar.f22504z.setSceneData(list2, new d(jVar, 0), new d(jVar, 1));
        } else {
            List list4 = bVar.f9705a;
            ArrayList arrayList2 = new ArrayList(cn.n.u0(list4, 10));
            Iterator it2 = list4.iterator();
            while (it2.hasNext()) {
                arrayList2.add(Integer.valueOf(((Task) it2.next()).key.f4893id));
            }
            LogTagBuildersKt.warn(jVar, "Skip to set sceneData : requestedIds = " + list + " != currentIds = " + arrayList + ", prevIds: " + arrayList2);
        }
        return mm.n.f17980a;
    }
}
