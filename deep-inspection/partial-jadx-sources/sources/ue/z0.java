package ue;

import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.honeyspace.sdk.source.entity.ScreenshotTask;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class z0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Iterable f23991e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f23992h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f23993i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public /* synthetic */ Object f23994j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ List f23995k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23996l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z0(TaskViewModel taskViewModel, List list, Continuation continuation) {
        super(2, continuation);
        this.f23995k = list;
        this.f23996l = taskViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        z0 z0Var = new z0(this.f23996l, this.f23995k, continuation);
        z0Var.f23994j = obj;
        return z0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((z0) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Object next;
        Iterable thumbnailDataList;
        Iterator it;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23993i;
        if (i6 == 0) {
            uh.a.l0(obj);
            flowCollector = (FlowCollector) this.f23994j;
            List list = this.f23995k;
            ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
            Iterator it2 = list.iterator();
            while (it2.hasNext()) {
                arrayList.add(Boxing.boxInt(((Task) it2.next()).key.f4893id));
            }
            Iterator it3 = this.f23996l.f7372x.iterator();
            do {
                if (!it3.hasNext()) {
                    next = null;
                    break;
                }
                next = it3.next();
            } while (!gi.k.d(arrayList, ((ScreenshotTask) next).getTaskIdList()));
            ScreenshotTask screenshotTask = (ScreenshotTask) next;
            if (screenshotTask != null && (thumbnailDataList = screenshotTask.getThumbnailDataList()) != null) {
                it = thumbnailDataList.iterator();
            }
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        it = this.f23992h;
        thumbnailDataList = this.f23991e;
        flowCollector = (FlowCollector) this.f23994j;
        uh.a.l0(obj);
        while (it.hasNext()) {
            ThumbnailData thumbnailData = (ThumbnailData) it.next();
            this.f23994j = flowCollector;
            this.f23991e = thumbnailDataList;
            this.f23992h = it;
            this.f23993i = 1;
            if (flowCollector.emit(thumbnailData, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        return mm.n.f17980a;
    }
}
