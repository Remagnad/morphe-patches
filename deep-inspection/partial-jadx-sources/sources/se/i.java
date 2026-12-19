package se;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.taskScene.TaskSceneData;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ j f22491e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(j jVar) {
        super(2);
        this.f22491e = jVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        List list = (List) obj;
        List<TaskSceneData> list2 = (List) obj2;
        gi.k.m(list, "requestedIds");
        gi.k.m(list2, "thumbnailData");
        j jVar = this.f22491e;
        LogTagBuildersKt.info(jVar, "loadThumbnail, requestedIds = " + list);
        jVar.u().getRecent().getValue();
        jVar.f22504z.setSceneData(list2, new d(jVar, 2), new d(jVar, 3));
        return mm.n.f17980a;
    }
}
