package f9;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.util.Log;
import com.android.systemui.flags.FlagManager;
import com.netflix.partner.INetflixPartner;
import com.samsung.android.sdk.cover.ScoverState;
import kotlinx.coroutines.channels.ChannelResult;
import kotlinx.coroutines.channels.ProducerScope;

/* JADX INFO: loaded from: classes.dex */
public final class j0 implements ServiceConnection {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ l0 f10582a;

    public j0(l0 l0Var) {
        this.f10582a = l0Var;
    }

    @Override // android.content.ServiceConnection
    public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        gi.k.m(componentName, FlagManager.EXTRA_NAME);
        gi.k.m(iBinder, "service");
        INetflixPartner iNetflixPartnerAsInterface = INetflixPartner.Stub.asInterface(iBinder);
        l0 l0Var = this.f10582a;
        l0Var.f10620e = iNetflixPartnerAsInterface;
        l0Var.f10631p = l0Var.f10629n;
        Log.d(l0Var.f10617b, "Remote service Connected");
        ProducerScope producerScope = l0Var.f10634s;
        if (producerScope != null) {
            ChannelResult.m209boximpl(producerScope.mo204trySendJP2dKIU(Boolean.TRUE));
        }
        try {
            INetflixPartner iNetflixPartner = l0Var.f10620e;
            int apiVersion = iNetflixPartner != null ? iNetflixPartner.getApiVersion() : 0;
            l0Var.f10623h = Float.parseFloat((apiVersion >> 8) + "." + (apiVersion & ScoverState.TYPE_NFC_SMART_COVER));
            Log.d(l0Var.f10617b, "version: " + l0Var.f10623h);
        } catch (Exception e3) {
            Log.d(l0Var.f10617b, "fail to get netflix version: " + e3);
            l0Var.f10623h = 0.0f;
        }
    }

    @Override // android.content.ServiceConnection
    public final void onServiceDisconnected(ComponentName componentName) {
        gi.k.m(componentName, FlagManager.EXTRA_NAME);
        l0 l0Var = this.f10582a;
        l0Var.f10620e = null;
        l0Var.f10631p = l0Var.f10630o;
        Log.d(l0Var.f10617b, "Remote service disconnected");
    }
}
