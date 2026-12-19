package ta;

import com.honeyspace.common.Rune;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.ScreenGridViewModel;
import java.util.List;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public DisplayType f23007e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f23008h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ScreenGridViewModel f23009i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ List f23010j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(ScreenGridViewModel screenGridViewModel, List list, Continuation continuation) {
        super(2, continuation);
        this.f23009i = screenGridViewModel;
        this.f23010j = list;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new q(this.f23009i, this.f23010j, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        DisplayType displayType;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23008h;
        List list = this.f23010j;
        ScreenGridViewModel screenGridViewModel = this.f23009i;
        if (i6 != 0) {
            if (i6 == 1) {
                displayType = this.f23007e;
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
        displayType = (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && (DeviceStatusSource.DefaultImpls.isCoverState$default(screenGridViewModel.f6746j, false, 1, null) || screenGridViewModel.f6747k.isCoverSyncedDisplay())) ? DisplayType.COVER : DisplayType.MAIN;
        PreferenceDataSource preferenceDataSource = screenGridViewModel.f6748l;
        Integer numBoxInt = Boxing.boxInt(Integer.parseInt((String) list.get(screenGridViewModel.e() ? 1 : 0)));
        this.f23007e = displayType;
        this.f23008h = 1;
        if (preferenceDataSource.save(PreferenceDataSource.Constants.KEY_APPLIST_CELLX, numBoxInt, displayType, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        PreferenceDataSource preferenceDataSource2 = screenGridViewModel.f6748l;
        Integer numBoxInt2 = Boxing.boxInt(Integer.parseInt((String) list.get(!screenGridViewModel.e() ? 1 : 0)));
        this.f23007e = null;
        this.f23008h = 2;
        if (preferenceDataSource2.save(PreferenceDataSource.Constants.KEY_APPLIST_CELLY, numBoxInt2, displayType, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
