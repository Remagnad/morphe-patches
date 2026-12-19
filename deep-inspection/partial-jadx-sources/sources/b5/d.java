package b5;

import android.os.IInterface;
import android.view.IRemoteAnimationRunner;
import android.window.IOnBackInvokedCallback;
import com.android.internal.view.AppearanceRegion;

/* JADX INFO: loaded from: classes.dex */
public interface d extends IInterface {
    void D(IOnBackInvokedCallback iOnBackInvokedCallback, IRemoteAnimationRunner iRemoteAnimationRunner);

    void e();

    void g(AppearanceRegion appearanceRegion);
}
