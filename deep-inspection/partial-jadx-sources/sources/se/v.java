package se;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.taskScene.TaskSceneData;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class v extends kotlin.jvm.internal.k implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ w f22538e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public v(w wVar) {
        super(2);
        this.f22538e = wVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        List list = (List) obj;
        List<TaskSceneData> list2 = (List) obj2;
        gi.k.m(list, "requestedIds");
        gi.k.m(list2, "thumbnailData");
        w wVar = this.f22538e;
        LogTagBuildersKt.info(wVar, "loadThumbnail, requestedIds = " + list);
        wVar.u().getRecent().getValue();
        wVar.f22551z.setSceneData(list2, new s(wVar, 2), new s(wVar, 3));
        return mm.n.f17980a;
    }
}
