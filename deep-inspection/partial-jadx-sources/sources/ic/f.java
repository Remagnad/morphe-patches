package ic;

import android.view.DragEvent;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14222e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o f14223h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ DragEvent f14224i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f14225j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ ArrayList f14226k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ int f14227l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.v f14228m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(o oVar, DragEvent dragEvent, boolean z2, ArrayList arrayList, int i6, kotlin.jvm.internal.v vVar, Continuation continuation) {
        super(2, continuation);
        this.f14223h = oVar;
        this.f14224i = dragEvent;
        this.f14225j = z2;
        this.f14226k = arrayList;
        this.f14227l = i6;
        this.f14228m = vVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f14223h, this.f14224i, this.f14225j, this.f14226k, this.f14227l, this.f14228m, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14222e;
        o oVar = this.f14223h;
        if (i6 == 0) {
            uh.a.l0(obj);
            DragInfo dragInfo = oVar.f14264i.getDragInfo(this.f14224i);
            if (this.f14225j) {
                if ((dragInfo != null && dragInfo.from(HoneyType.FOLDER)) && dragInfo.getDragItems().size() > 1) {
                    if (oVar.f14263h.getChildCount() + dragInfo.getDragItems().size() > oVar.o()) {
                        this.f14222e = 1;
                        if (DelayKt.delay(50L, this) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        HotseatCellLayout hotseatCellLayout = oVar.f14263h;
        ArrayList arrayList = this.f14226k;
        hotseatCellLayout.t(arrayList, false);
        int i10 = this.f14227l;
        boolean z2 = this.f14228m.f16615e;
        HotseatCellLayout hotseatCellLayout2 = oVar.f14263h;
        hotseatCellLayout2.getClass();
        gi.k.m(arrayList, "dropItems");
        HotseatViewModel hotseatViewModel = hotseatCellLayout2.f6964n;
        if (hotseatViewModel == null) {
            gi.k.Z("viewModel");
            throw null;
        }
        BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(hotseatViewModel), null, null, new jc.s(arrayList, hotseatViewModel, z2, new hc.c(1, hotseatCellLayout2), i10, null), 3, null);
        oVar.f();
        return mm.n.f17980a;
    }
}
