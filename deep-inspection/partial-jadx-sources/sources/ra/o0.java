package ra;

import android.content.Context;
import android.view.View;
import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class o0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21537e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p0 f21538h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ oa.y f21539i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ View f21540j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o0(p0 p0Var, oa.y yVar, View view, Continuation continuation) {
        super(2, continuation);
        this.f21538h = p0Var;
        this.f21539i = yVar;
        this.f21540j = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o0(this.f21538h, this.f21539i, this.f21540j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f21537e;
        p0 p0Var = this.f21538h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            p0Var.f21549g.dismiss();
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        PreferenceDataSource preferenceDataSource = p0Var.f21545c;
        String strName = PreferenceDataSource.SortType.CUSTOM_GRID.name();
        this.f21537e = 1;
        if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_APPLIST_VIEW_TYPE, strName, null, this, 4, null) == coroutine_suspended) {
            return coroutine_suspended;
        }
        if (p0Var.f21547e.isScreenReaderEnabled()) {
            Context context = p0Var.f21543a.getContext();
            gi.k.l(context, "parent.context");
            p0Var.a(this.f21539i, context);
            View view = this.f21540j;
            view.announceForAccessibility(view.getContentDescription());
            this.f21537e = 2;
            if (DelayKt.delay(1500L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        p0Var.f21549g.dismiss();
        return mm.n.f17980a;
    }
}
