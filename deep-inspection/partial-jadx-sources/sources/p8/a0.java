package p8;

import com.honeyspace.sdk.source.HomeUpDataSource;
import com.sec.android.app.launcher.plugins.folder.FolderSettingPlugin;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class a0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19750e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ FolderSettingPlugin.FolderBgSetting f19751h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f19752i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a0(FolderSettingPlugin.FolderBgSetting folderBgSetting, i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f19751h = folderBgSetting;
        this.f19752i = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new a0(this.f19751h, this.f19752i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((a0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19750e;
        if (i6 == 0) {
            uh.a.l0(obj);
            FolderSettingPlugin.FolderBgSetting folderBgSetting = this.f19751h;
            HomeUpDataSource.FolderSetting folderSetting = new HomeUpDataSource.FolderSetting(folderBgSetting.bgColorEnabled(), folderBgSetting.bgBlurEnabled());
            HomeUpDataSource homeUp = this.f19752i.c().getHomeUp();
            this.f19750e = 1;
            if (homeUp.save(folderSetting, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
