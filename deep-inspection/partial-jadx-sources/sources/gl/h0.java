package gl;

import android.text.TextUtils;
import android.util.Log;
import com.samsung.android.sdk.bixby2.provider.CapsuleProvider;
import com.sec.android.app.launcher.LauncherApplication;
import java.util.Timer;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ LauncherApplication f12283e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(LauncherApplication launcherApplication, Continuation continuation) {
        super(2, continuation);
        this.f12283e = launcherApplication;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h0(this.f12283e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h0 h0Var = (h0) create((CoroutineScope) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        h0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        LauncherApplication launcherApplication = this.f12283e;
        if (launcherApplication == null) {
            String str = nh.a.f18215a;
            throw new IllegalArgumentException("App Context is NULL. pass valid context.");
        }
        if (nh.a.f18216b == null) {
            nh.a.f18216b = new nh.a();
        }
        nh.a aVar = nh.a.f18216b;
        String packageName = launcherApplication.getPackageName();
        aVar.getClass();
        if (TextUtils.isEmpty(packageName)) {
            throw new IllegalArgumentException("package name is null or empty.");
        }
        Object obj2 = CapsuleProvider.f7663n;
        synchronized (obj2) {
            if (!CapsuleProvider.f7661l) {
                CapsuleProvider.f7661l = true;
                Log.i("CapsuleProvider_1.0.26", "releasing initialize wait lock.");
                obj2.notify();
            }
        }
        new Timer().schedule(new oh.a(), 3000L);
        Log.i(nh.a.f18215a, "initialized");
        return mm.n.f17980a;
    }
}
