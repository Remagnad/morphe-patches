package ac;

import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public DisplayType f354e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f355h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HomeGridViewModel f356i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(HomeGridViewModel homeGridViewModel, Continuation continuation) {
        super(2, continuation);
        this.f356i = homeGridViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c(this.f356i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        DisplayType displayType;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f355h;
        HomeGridViewModel homeGridViewModel = this.f356i;
        if (i6 != 0) {
            if (i6 == 1) {
                displayType = this.f354e;
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return n.f17980a;
        }
        uh.a.l0(obj);
        displayType = homeGridViewModel.f6926k.isCoverGridState() ? DisplayType.COVER : DisplayType.MAIN;
        Integer numBoxInt = Boxing.boxInt(Integer.parseInt((String) dn.n.D0((CharSequence) homeGridViewModel.f6930o.getValue(), new String[]{"x"}).get(homeGridViewModel.d() ? 1 : 0)));
        this.f354e = displayType;
        this.f355h = 1;
        if (homeGridViewModel.f6924i.save(PreferenceDataSource.Constants.KEY_WORKSPACE_CELLX, numBoxInt, displayType, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        PreferenceDataSource preferenceDataSource = homeGridViewModel.f6924i;
        Integer numBoxInt2 = Boxing.boxInt(Integer.parseInt((String) dn.n.D0((CharSequence) homeGridViewModel.f6930o.getValue(), new String[]{"x"}).get(1 ^ (homeGridViewModel.d() ? 1 : 0))));
        this.f354e = null;
        this.f355h = 2;
        if (preferenceDataSource.save(PreferenceDataSource.Constants.KEY_WORKSPACE_CELLY, numBoxInt2, displayType, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return n.f17980a;
    }
}
