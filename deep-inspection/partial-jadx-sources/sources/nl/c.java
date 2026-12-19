package nl;

import android.os.Handler;
import android.os.IBinder;
import android.os.Message;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes2.dex */
public final class c implements Handler.Callback, IBinder.DeathRecipient, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ m f18232e;

    public c(m mVar) {
        this.f18232e = mVar;
    }

    @Override // android.os.IBinder.DeathRecipient
    public final void binderDied() {
        LogTagBuildersKt.info(this, hashCode() + " binderDied");
        this.f18232e.b();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "PreviewLifecycleObserver";
    }

    @Override // android.os.Handler.Callback
    public final boolean handleMessage(Message message) {
        gi.k.m(message, "message");
        LogTagBuildersKt.info(this, hashCode() + " handleMessage");
        this.f18232e.b();
        return true;
    }
}
