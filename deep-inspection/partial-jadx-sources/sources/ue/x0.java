package ue;

import com.android.systemui.shared.recents.model.ThumbnailData;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.common.taskScene.domain.repository.AppLockRepository;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ ThumbnailData f23977e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ boolean f23978h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ TaskViewModel f23979i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(TaskViewModel taskViewModel, Continuation continuation) {
        super(3, continuation);
        this.f23979i = taskViewModel;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        boolean zBooleanValue = ((Boolean) obj2).booleanValue();
        x0 x0Var = new x0(this.f23979i, (Continuation) obj3);
        x0Var.f23977e = (ThumbnailData) obj;
        x0Var.f23978h = zBooleanValue;
        return x0Var.invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ThumbnailData thumbnailData = this.f23977e;
        boolean z2 = this.f23978h;
        return TaskSceneExtensionKt.getTaskSceneData(thumbnailData, z2 ? ((AppLockRepository) this.f23979i.f7369t.getValue()).getAppLockBitmap() : thumbnailData.thumbnail, z2);
    }
}
