package ya;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.AddFolderItemEventData;
import com.honeyspace.ui.honeypots.appspicker.viewmodel.AppsPickerViewModel;
import java.util.Map;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25998e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsPickerViewModel f25999h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Map f26000i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ AddFolderItemEventData f26001j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(AppsPickerViewModel appsPickerViewModel, Map map, AddFolderItemEventData addFolderItemEventData, Continuation continuation) {
        super(2, continuation);
        this.f25999h = appsPickerViewModel;
        this.f26000i = map;
        this.f26001j = addFolderItemEventData;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b(this.f25999h, this.f26000i, this.f26001j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25998e;
        if (i6 == 0) {
            uh.a.l0(obj);
            String str = "addFolderAppItem size: " + this.f26000i.size();
            AppsPickerViewModel appsPickerViewModel = this.f25999h;
            LogTagBuildersKt.info(appsPickerViewModel, str);
            MutableSharedFlow event = HoneySharedDataKt.getEvent(appsPickerViewModel.f6766i, "AddFolderItem");
            if (event != null) {
                this.f25998e = 1;
                if (event.emit(this.f26001j, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}
