package p4;

import androidx.fragment.app.y;
import com.android.homescreen.easyWidget.EasyModeWidgetSettingsView;
import com.honeyspace.sdk.source.EasyModeWidgetDataSource;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.internal.z;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19674e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ EasyModeWidgetSettingsView f19675h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ z f19676i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ k f19677j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ int f19678k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(EasyModeWidgetSettingsView easyModeWidgetSettingsView, z zVar, k kVar, int i6, Continuation continuation) {
        super(2, continuation);
        this.f19675h = easyModeWidgetSettingsView;
        this.f19676i = zVar;
        this.f19677j = kVar;
        this.f19678k = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new j(this.f19675h, this.f19676i, this.f19677j, this.f19678k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((j) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19674e;
        if (i6 == 0) {
            uh.a.l0(obj);
            EasyModeWidgetSettingsView easyModeWidgetSettingsView = this.f19675h;
            EasyModeWidgetDataSource easyModeWidgetDataSource = easyModeWidgetSettingsView.f4754o;
            if (easyModeWidgetDataSource == null) {
                gi.k.Z("dataSource");
                throw null;
            }
            StateFlow<Boolean> darkModeMatch = easyModeWidgetDataSource.getDarkModeMatch();
            i iVar = new i(this.f19676i, easyModeWidgetSettingsView, this.f19677j, this.f19678k);
            this.f19674e = 1;
            if (darkModeMatch.collect(iVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        throw new y();
    }
}
