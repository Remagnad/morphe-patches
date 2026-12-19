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
public final class n0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21531e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ p0 f21532h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ oa.y f21533i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ View f21534j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(p0 p0Var, oa.y yVar, View view, Continuation continuation) {
        super(2, continuation);
        this.f21532h = p0Var;
        this.f21533i = yVar;
        this.f21534j = view;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new n0(this.f21532h, this.f21533i, this.f21534j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((n0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f21531e;
        p0 p0Var = this.f21532h;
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
        String strName = PreferenceDataSource.SortType.ALPHABETIC_GRID.name();
        this.f21531e = 1;
        if (PreferenceDataSource.DefaultImpls.save$default(preferenceDataSource, PreferenceDataSource.Constants.KEY_APPLIST_VIEW_TYPE, strName, null, this, 4, null) == coroutine_suspended) {
            return coroutine_suspended;
        }
        if (p0Var.f21547e.isScreenReaderEnabled()) {
            Context context = p0Var.f21543a.getContext();
            gi.k.l(context, "parent.context");
            p0Var.a(this.f21533i, context);
            View view = this.f21534j;
            view.announceForAccessibility(view.getContentDescription());
            this.f21531e = 2;
            if (DelayKt.delay(1500L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        }
        p0Var.f21549g.dismiss();
        return mm.n.f17980a;
    }
}
