package p4;

import android.content.Context;
import android.provider.Settings;
import com.honeyspace.sdk.source.EasyModeWidgetDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19682e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m f19683h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(m mVar, Continuation continuation) {
        super(2, continuation);
        this.f19683h = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f19683h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19682e;
        if (i6 == 0) {
            uh.a.l0(obj);
            m mVar = this.f19683h;
            EasyModeWidgetDataSource easyModeWidgetDataSource = mVar.f19690g;
            if (easyModeWidgetDataSource == null) {
                gi.k.Z("dataSource");
                throw null;
            }
            Context context = mVar.f19684a;
            gi.k.m(context, "context");
            Integer numBoxInt = Boxing.boxInt(Settings.System.getInt(context.getContentResolver(), "easy_mode_switch", 1) == 0 ? 1 : 0);
            this.f19682e = 1;
            if (easyModeWidgetDataSource.save("easy_mode_type_", numBoxInt, this) == coroutine_suspended) {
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
