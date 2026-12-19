package ce;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import com.android.systemui.shared.recents.model.Task;
import com.android.systemui.shared.recents.model.ThumbnailData;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;

/* JADX INFO: loaded from: classes2.dex */
public final class j implements fe.c, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f4587e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineDispatcher f4588h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySystemSource f4589i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final RecentStyler f4590j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String f4591k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final mm.j f4592l;

    @Inject
    public j(@ApplicationContext Context context, CoroutineDispatcher coroutineDispatcher, HoneySystemSource honeySystemSource, RecentStyler recentStyler) {
        gi.k.m(context, "context");
        gi.k.m(coroutineDispatcher, "dispatcher");
        gi.k.m(honeySystemSource, "honeySystemSource");
        gi.k.m(recentStyler, "styler");
        this.f4587e = context;
        this.f4588h = coroutineDispatcher;
        this.f4589i = honeySystemSource;
        this.f4590j = recentStyler;
        this.f4591k = "TaskDataRepositoryImpl";
        this.f4592l = gi.k.G(new c(this));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object a(j jVar, Task.TaskKey taskKey, Continuation continuation) {
        d dVar;
        ComponentKey componentKey;
        jVar.getClass();
        if (continuation instanceof d) {
            dVar = (d) continuation;
            int i6 = dVar.f4557j;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                dVar.f4557j = i6 - Integer.MIN_VALUE;
            } else {
                dVar = new d(jVar, continuation);
            }
        } else {
            dVar = new d(jVar, continuation);
        }
        Object obj = dVar.f4555h;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = dVar.f4557j;
        if (i10 == 0) {
            uh.a.l0(obj);
            ComponentName component = taskKey.getComponent();
            gi.k.l(component, "key.component");
            ComponentKey componentKey2 = new ComponentKey(component, taskKey.userId);
            e eVar = new e(jVar, componentKey2, taskKey, null);
            dVar.f4554e = componentKey2;
            dVar.f4557j = 1;
            Object objWithContext = BuildersKt.withContext(jVar.f4588h, eVar, dVar);
            if (objWithContext == coroutine_suspended) {
                return coroutine_suspended;
            }
            obj = objWithContext;
            componentKey = componentKey2;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            componentKey = dVar.f4554e;
            uh.a.l0(obj);
        }
        mm.f fVar = (mm.f) obj;
        return new ee.a(componentKey, (Drawable) fVar.f17966e, (CharSequence) fVar.f17967h);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0016  */
    public static final Object b(j jVar, Task task, boolean z2, Continuation continuation) {
        f fVar;
        Object obj;
        jVar.getClass();
        if (continuation instanceof f) {
            fVar = (f) continuation;
            int i6 = fVar.f4567k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                fVar.f4567k = i6 - Integer.MIN_VALUE;
            } else {
                fVar = new f(jVar, continuation);
            }
        } else {
            fVar = new f(jVar, continuation);
        }
        Object objWithContext = fVar.f4565i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = fVar.f4567k;
        if (i10 == 0) {
            uh.a.l0(objWithContext);
            g gVar = new g(jVar, task, z2, null);
            fVar.f4563e = jVar;
            fVar.f4564h = task;
            fVar.f4567k = 1;
            objWithContext = BuildersKt.withContext(jVar.f4588h, gVar, fVar);
            obj = coroutine_suspended;
            if (objWithContext != coroutine_suspended) {
            }
            return obj;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        task = fVar.f4564h;
        jVar = fVar.f4563e;
        uh.a.l0(objWithContext);
        ThumbnailData thumbnailData = (ThumbnailData) objWithContext;
        Bitmap bitmap = thumbnailData.thumbnail;
        obj = thumbnailData;
        if (bitmap == null) {
            LogTagBuildersKt.info(jVar, "taskId = " + task.key.f4893id + ", thumbnail is null");
            obj = thumbnailData;
        }
        return obj;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4591k;
    }
}
