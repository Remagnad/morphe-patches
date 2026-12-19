package s8;

import android.os.IBinder;
import android.window.RemoteTransition;
import android.window.TransitionFilter;
import com.android.systemui.shared.launcher.ScTransactionCompat;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.transition.ShellTransitions;
import java.util.LinkedHashMap;
import java.util.Map;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class l implements h5.c, ShellTransitions, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ h5.c f22049e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f22050h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public h5.c f22051i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public IBinder f22052j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final LinkedHashMap f22053k;

    @Inject
    public l() {
        h5.a aVar = new h5.a();
        this.f22049e = aVar;
        this.f22050h = "ShellTransitionsImpl";
        this.f22051i = aVar;
        this.f22053k = new LinkedHashMap();
    }

    @Override // h5.c
    public final void N(RemoteTransition remoteTransition) {
        this.f22049e.N(remoteTransition);
    }

    public final void Y() {
        IBinder iBinderU = this.f22052j;
        if (iBinderU == null) {
            return;
        }
        try {
            h5.c cVar = this.f22051i;
            if (!(cVar instanceof h5.a)) {
                iBinderU = cVar.u();
            }
            ScTransactionCompat.setDefaultApplyToken(iBinderU);
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "Failed to set Token : " + e3);
        }
    }

    @Override // android.os.IInterface
    public final IBinder asBinder() {
        return this.f22049e.asBinder();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f22050h;
    }

    @Override // com.honeyspace.sdk.transition.ShellTransitions
    public final void registerRemoteTransition(RemoteTransition remoteTransition, TransitionFilter transitionFilter) {
        gi.k.m(remoteTransition, "remoteTransition");
        gi.k.m(transitionFilter, "filter");
        try {
            LogTagBuildersKt.info(this, "registerRemoteTransition, remoteTransition: " + remoteTransition);
            this.f22051i.w(remoteTransition, transitionFilter);
            LinkedHashMap linkedHashMap = this.f22053k;
            if (linkedHashMap.containsKey(remoteTransition)) {
                return;
            }
            linkedHashMap.put(remoteTransition, transitionFilter);
        } catch (Exception e3) {
            throw new IllegalStateException(String.valueOf(e3).toString());
        }
    }

    @Override // com.honeyspace.sdk.transition.ShellTransitions
    public final void setProxy(h5.c cVar) {
        gi.k.m(cVar, "proxy");
        LogTagBuildersKt.debug(this, "setProxy() called with: binder = " + cVar);
        this.f22051i = cVar;
        for (Map.Entry entry : new LinkedHashMap(this.f22053k).entrySet()) {
            registerRemoteTransition((RemoteTransition) entry.getKey(), (TransitionFilter) entry.getValue());
        }
        Y();
    }

    @Override // com.honeyspace.sdk.transition.ShellTransitions
    public final void shareTransactionQueue() {
        if (this.f22052j == null) {
            this.f22052j = ScTransactionCompat.getDefaultApplyToken();
        }
        Y();
    }

    @Override // h5.c
    public final IBinder u() {
        return this.f22049e.u();
    }

    @Override // com.honeyspace.sdk.transition.ShellTransitions
    public final void unregisterRemoteTransition(RemoteTransition remoteTransition) {
        gi.k.m(remoteTransition, "remoteTransition");
        try {
            LogTagBuildersKt.info(this, "unregisterRemoteTransition, remoteTransition: " + remoteTransition);
            this.f22051i.N(remoteTransition);
            this.f22053k.remove(remoteTransition);
        } catch (Exception e3) {
            throw new IllegalStateException(String.valueOf(e3).toString());
        }
    }

    @Override // com.honeyspace.sdk.transition.ShellTransitions
    public final void unshareTransactionQueue() {
        IBinder iBinder = this.f22052j;
        if (iBinder == null) {
            return;
        }
        ScTransactionCompat.setDefaultApplyToken(iBinder);
        this.f22052j = null;
    }

    @Override // h5.c
    public final void w(RemoteTransition remoteTransition, TransitionFilter transitionFilter) {
        this.f22049e.w(remoteTransition, transitionFilter);
    }
}
