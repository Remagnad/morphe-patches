package p4;

import com.android.homescreen.easyWidget.EasyModeWidgetSettingsView;
import com.honeyspace.sdk.source.EasyModeWidgetDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19663e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ EasyModeWidgetSettingsView f19664h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ k f19665i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(EasyModeWidgetSettingsView easyModeWidgetSettingsView, k kVar, Continuation continuation) {
        super(2, continuation);
        this.f19664h = easyModeWidgetSettingsView;
        this.f19665i = kVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f19664h, this.f19665i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19663e;
        if (i6 == 0) {
            uh.a.l0(obj);
            EasyModeWidgetDataSource easyModeWidgetDataSource = this.f19664h.f4754o;
            if (easyModeWidgetDataSource == null) {
                gi.k.Z("dataSource");
                throw null;
            }
            Integer numBoxInt = Boxing.boxInt(this.f19665i.f19681a);
            this.f19663e = 1;
            if (easyModeWidgetDataSource.save("easy_mode_widget_theme_", numBoxInt, this) == coroutine_suspended) {
                return coroutine_suspended;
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
