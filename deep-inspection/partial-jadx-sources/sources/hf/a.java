package hf;

import android.graphics.Point;
import android.util.Size;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f13613e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f13614h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ WidgetExpandViewModel f13615i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f13616j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f13617k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ Point f13618l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(WidgetExpandViewModel widgetExpandViewModel, int i6, int i10, Point point, Continuation continuation) {
        super(2, continuation);
        this.f13615i = widgetExpandViewModel;
        this.f13616j = i6;
        this.f13617k = i10;
        this.f13618l = point;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a aVar = new a(this.f13615i, this.f13616j, this.f13617k, this.f13618l, continuation);
        aVar.f13614h = obj;
        return aVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f13613e;
        if (i6 == 0) {
            uh.a.l0(obj);
            FlowCollector flowCollector = (FlowCollector) this.f13614h;
            WidgetSizeUtil widgetSizeUtil = this.f13615i.f7412i;
            int i10 = this.f13616j;
            int i11 = this.f13617k;
            Point workspaceScreenSize = this.f13618l;
            if (workspaceScreenSize.x == 0 || workspaceScreenSize.y == 0) {
                workspaceScreenSize = widgetSizeUtil.getWorkspaceScreenSize();
            }
            Size widgetSizePx$default = WidgetSizeUtil.getWidgetSizePx$default(widgetSizeUtil, i10, i11, workspaceScreenSize, null, false, 24, null);
            this.f13613e = 1;
            if (flowCollector.emit(widgetSizePx$default, this) == coroutine_suspended) {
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
