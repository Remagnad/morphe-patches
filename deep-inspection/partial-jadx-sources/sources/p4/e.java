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
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19660e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ EasyModeWidgetSettingsView f19661h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f19662i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(EasyModeWidgetSettingsView easyModeWidgetSettingsView, boolean z2, Continuation continuation) {
        super(2, continuation);
        this.f19661h = easyModeWidgetSettingsView;
        this.f19662i = z2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f19661h, this.f19662i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19660e;
        if (i6 == 0) {
            uh.a.l0(obj);
            EasyModeWidgetDataSource easyModeWidgetDataSource = this.f19661h.f4754o;
            if (easyModeWidgetDataSource == null) {
                gi.k.Z("dataSource");
                throw null;
            }
            Boolean boolBoxBoolean = Boxing.boxBoolean(this.f19662i);
            this.f19660e = 1;
            if (easyModeWidgetDataSource.save("easy_mode_widget_dark_mode_match_", boolBoxBoolean, this) == coroutine_suspended) {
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
