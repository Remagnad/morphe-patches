package of;

import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHost;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class w1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ n2 f19331e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Context f19332h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f19333i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ AppWidgetProviderInfo f19334j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w1(n2 n2Var, Context context, int i6, AppWidgetProviderInfo appWidgetProviderInfo, Continuation continuation) {
        super(2, continuation);
        this.f19331e = n2Var;
        this.f19332h = context;
        this.f19333i = i6;
        this.f19334j = appWidgetProviderInfo;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new w1(this.f19331e, this.f19332h, this.f19333i, this.f19334j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((w1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HoneyAppWidgetHost honeyAppWidgetHost = this.f19331e.f19189i;
        Context context = this.f19332h;
        gi.k.l(context, "context");
        return honeyAppWidgetHost.createWidgetView(context, this.f19333i, this.f19334j);
    }
}
