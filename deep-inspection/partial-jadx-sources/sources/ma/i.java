package ma;

import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17620e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistViewModel f17621h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ha.e f17622i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ha.e f17623j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i(ApplistViewModel applistViewModel, ha.e eVar, ha.e eVar2, Continuation continuation) {
        super(2, continuation);
        this.f17621h = applistViewModel;
        this.f17622i = eVar;
        this.f17623j = eVar2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new i(this.f17621h, this.f17622i, this.f17623j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((i) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17620e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ha.c cVar = (ha.c) this.f17622i;
            FolderItem folderItem = ((ha.d) this.f17623j).f12936e;
            this.f17620e = 1;
            if (this.f17621h.g0(cVar, folderItem, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
