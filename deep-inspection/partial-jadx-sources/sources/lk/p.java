package lk;

import android.content.ComponentName;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.util.GroupTask;
import com.samsung.app.honeyspace.edge.fromrecent.entity.FromRecentItem;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ List f17254e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ t f17255h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(t tVar, List list, Continuation continuation) {
        super(2, continuation);
        this.f17254e = list;
        this.f17255h = tVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new p(this.f17255h, this.f17254e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((p) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        CopyOnWriteArrayList copyOnWriteArrayList = new CopyOnWriteArrayList();
        Iterator it = this.f17254e.iterator();
        while (it.hasNext()) {
            for (Task task : ((GroupTask) it.next()).getTasks()) {
                Task.TaskKey taskKey = task.key;
                if (taskKey.originallySupportedSplitScreen) {
                    ComponentName component = taskKey.getComponent();
                    gi.k.l(component, ExternalMethodEvent.COMPONENT_NAME);
                    if (this.f17255h.g(component)) {
                        copyOnWriteArrayList.add(new FromRecentItem(null, new ComponentKey(component, task.key.userId), task.key.f4893id, null, null, null, 0, false, false, 505, null));
                    }
                }
            }
        }
        return copyOnWriteArrayList;
    }
}
