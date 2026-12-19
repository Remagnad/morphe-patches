package hf;

import com.honeyspace.ui.common.widget.ShortcutData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import java.util.ArrayList;
import java.util.Iterator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WidgetExpandViewModel f13639e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Iterator f13640h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f13641i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f13642j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public /* synthetic */ Object f13643k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ ArrayList f13644l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ WidgetExpandViewModel f13645m;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(ArrayList arrayList, WidgetExpandViewModel widgetExpandViewModel, Continuation continuation) {
        super(2, continuation);
        this.f13644l = arrayList;
        this.f13645m = widgetExpandViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        e eVar = new e(this.f13644l, this.f13645m, continuation);
        eVar.f13643k = obj;
        return eVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        FlowCollector flowCollector;
        Iterator it;
        WidgetExpandViewModel widgetExpandViewModel;
        int i6;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = this.f13642j;
        if (i10 == 0) {
            uh.a.l0(obj);
            flowCollector = (FlowCollector) this.f13643k;
            it = this.f13644l.iterator();
            widgetExpandViewModel = this.f13645m;
            i6 = 0;
        } else {
            if (i10 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            i6 = this.f13641i;
            it = this.f13640h;
            widgetExpandViewModel = this.f13639e;
            flowCollector = (FlowCollector) this.f13643k;
            uh.a.l0(obj);
        }
        while (it.hasNext()) {
            Object next = it.next();
            int i11 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            ShortcutData shortcutData = (ShortcutData) next;
            mm.f fVar = new mm.f(Boxing.boxInt(i6), shortcutData.getDrawable() != null ? shortcutData.getDrawable() : WidgetExpandViewModel.a(widgetExpandViewModel, shortcutData));
            this.f13643k = flowCollector;
            this.f13639e = widgetExpandViewModel;
            this.f13640h = it;
            this.f13641i = i11;
            this.f13642j = 1;
            if (flowCollector.emit(fVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
            i6 = i11;
        }
        return mm.n.f17980a;
    }
}
