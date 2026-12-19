package gf;

import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandContainer;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12165e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ef.i f12166h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ArrayList f12167i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ListExpandContainer f12168j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ f f12169k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ um.a f12170l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(ef.i iVar, ArrayList arrayList, ListExpandContainer listExpandContainer, f fVar, um.a aVar, Continuation continuation) {
        super(2, continuation);
        this.f12166h = iVar;
        this.f12167i = arrayList;
        this.f12168j = listExpandContainer;
        this.f12169k = fVar;
        this.f12170l = aVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new m(this.f12166h, this.f12167i, this.f12168j, this.f12169k, this.f12170l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((m) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12165e;
        if (i6 == 0) {
            uh.a.l0(obj);
            WidgetExpandViewModel widgetExpandViewModel = this.f12166h.f9770h;
            if (widgetExpandViewModel != null) {
                ArrayList arrayList = this.f12167i;
                gi.k.m(arrayList, "shortcutData");
                Flow flow = FlowKt.flow(new hf.e(arrayList, widgetExpandViewModel, null));
                if (flow != null) {
                    l lVar = new l(this.f12166h, this.f12167i, this.f12168j, this.f12169k, this.f12170l, 0);
                    this.f12165e = 1;
                    if (flow.collect(lVar, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
