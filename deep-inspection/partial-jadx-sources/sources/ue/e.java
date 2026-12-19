package ue;

import android.content.Context;
import com.android.systemui.shared.recents.model.Task;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.dump.DBDumpHelper;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ List f23838e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ i f23839h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f23840i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(List list, i iVar, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f23838e = list;
        this.f23839h = iVar;
        this.f23840i = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f23838e, this.f23839h, this.f23840i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        i iVar;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ArrayList<Task> arrayList = new ArrayList();
        Iterator it = this.f23838e.iterator();
        while (true) {
            boolean zHasNext = it.hasNext();
            iVar = this.f23839h;
            if (!zHasNext) {
                break;
            }
            Object next = it.next();
            if (iVar.l((Task) next)) {
                arrayList.add(next);
            }
        }
        for (Task task : arrayList) {
            LogTagBuildersKt.info(iVar, "deleteLockTask, id = " + task.key.f4893id);
            iVar.f23871l.clearLongLiveTask(task.key.f4893id);
            Object[] objArr = new Object[2];
            String packageName = task.key.getPackageName();
            gi.k.l(packageName, "it.key.packageName");
            objArr[0] = packageName;
            objArr[1] = this.f23840i ? DBDumpHelper.ICON_DB_NAME : "Options";
            Context context = iVar.f23869j;
            gi.k.m(context, "context");
            tf.d dVar = new tf.d(context);
            tf.a aVar = new tf.a();
            aVar.f23049a = "Stop keeping open";
            aVar.f23050b = objArr;
            tf.d.a(dVar, aVar);
        }
        Context context2 = iVar.f23869j;
        Object[] objArr2 = {Boxing.boxInt(iVar.k())};
        gi.k.m(context2, "context");
        tf.d dVar2 = new tf.d(context2);
        tf.a aVar2 = new tf.a();
        aVar2.f23049a = "# Keep opened";
        aVar2.f23050b = objArr2;
        tf.d.a(dVar2, aVar2);
        return mm.n.f17980a;
    }
}
