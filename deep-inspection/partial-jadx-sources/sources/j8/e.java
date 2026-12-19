package j8;

import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14932e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g f14933h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.x f14934i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.x f14935j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(g gVar, kotlin.jvm.internal.x xVar, kotlin.jvm.internal.x xVar2, Continuation continuation) {
        super(2, continuation);
        this.f14933h = gVar;
        this.f14934i = xVar;
        this.f14935j = xVar2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f14933h, this.f14934i, this.f14935j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14932e;
        g gVar = this.f14933h;
        if (i6 != 0) {
            if (i6 == 1) {
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        PreferenceDataSource preferenceDataSource = gVar.f14965l;
        Integer numBoxInt = Boxing.boxInt(this.f14934i.f16617e);
        DisplayType displayType = gVar.f14961h;
        this.f14932e = 1;
        if (preferenceDataSource.save(PreferenceDataSource.Constants.KEY_APPLIST_CELLX, numBoxInt, displayType, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        PreferenceDataSource preferenceDataSource2 = gVar.f14965l;
        Integer numBoxInt2 = Boxing.boxInt(this.f14935j.f16617e);
        DisplayType displayType2 = gVar.f14961h;
        this.f14932e = 2;
        if (preferenceDataSource2.save(PreferenceDataSource.Constants.KEY_APPLIST_CELLY, numBoxInt2, displayType2, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
