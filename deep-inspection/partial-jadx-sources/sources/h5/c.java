package h5;

import android.os.IBinder;
import android.os.IInterface;
import android.window.RemoteTransition;
import android.window.TransitionFilter;

/* JADX INFO: loaded from: classes.dex */
public interface c extends IInterface {
    void N(RemoteTransition remoteTransition);

    IBinder u();

    void w(RemoteTransition remoteTransition, TransitionFilter transitionFilter);
}
