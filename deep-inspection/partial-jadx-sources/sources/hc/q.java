package hc;

import android.graphics.Point;
import android.view.View;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.OpenDexDockedFolderData;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13435e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f13436h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ FolderItem f13437i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ h0 f13438j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(View view, FolderItem folderItem, h0 h0Var, Continuation continuation) {
        super(2, continuation);
        this.f13436h = view;
        this.f13437i = folderItem;
        this.f13438j = h0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f13436h, this.f13437i, this.f13438j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13435e;
        if (i6 == 0) {
            uh.a.l0(obj);
            int[] iArr = new int[2];
            this.f13436h.getLocationOnScreen(iArr);
            OpenDexDockedFolderData openDexDockedFolderData = new OpenDexDockedFolderData(this.f13437i, new Point(iArr[0], iArr[1]));
            MutableSharedFlow event = HoneySharedDataKt.getEvent(this.f13438j.f13303j, "OpenDexDockedFolder");
            if (event != null) {
                this.f13435e = 1;
                if (event.emit(openDexDockedFolderData, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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
