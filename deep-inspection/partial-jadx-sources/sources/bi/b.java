package bi;

import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeDataProvider;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3817e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeDataProvider f3818h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(AppsEdgeDataProvider appsEdgeDataProvider, Continuation continuation) {
        super(2, continuation);
        this.f3818h = appsEdgeDataProvider;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b(this.f3818h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f3817e;
        AppsEdgeDataProvider appsEdgeDataProvider = this.f3818h;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f3817e = 1;
            if (AppsEdgeDataProvider.a(appsEdgeDataProvider, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        int i10 = AppsEdgeDataProvider.f7689j;
        GlobalSettingsDataSource globalSettingsDataSource = (GlobalSettingsDataSource) appsEdgeDataProvider.f7690e.getValue();
        if (globalSettingsDataSource != null) {
            SettingsKey settingsKey = ki.a.f16546g;
            globalSettingsDataSource.put(settingsKey, settingsKey.getDef());
        }
        mm.j jVar = appsEdgeDataProvider.f7690e;
        GlobalSettingsDataSource globalSettingsDataSource2 = (GlobalSettingsDataSource) jVar.getValue();
        if (globalSettingsDataSource2 != null) {
            SettingsKey settingsKey2 = ki.a.f16547h;
            globalSettingsDataSource2.put(settingsKey2, settingsKey2.getDef());
        }
        GlobalSettingsDataSource globalSettingsDataSource3 = (GlobalSettingsDataSource) jVar.getValue();
        if (globalSettingsDataSource3 != null) {
            SettingsKey settingsKey3 = ki.a.f16548i;
            globalSettingsDataSource3.put(settingsKey3, settingsKey3.getDef());
        }
        GlobalSettingsDataSource globalSettingsDataSource4 = (GlobalSettingsDataSource) jVar.getValue();
        if (globalSettingsDataSource4 != null) {
            SettingsKey settingsKey4 = ki.a.f16545f;
            globalSettingsDataSource4.put(settingsKey4, settingsKey4.getDef());
        }
        return mm.n.f17980a;
    }
}
