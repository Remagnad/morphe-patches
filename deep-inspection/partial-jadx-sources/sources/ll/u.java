package ll;

import android.view.InputEvent;
import com.android.systemui.shared.system.InputChannelCompat;
import com.sec.android.app.launcher.globalgesture.TouchInteractionService;

/* JADX INFO: loaded from: classes2.dex */
public final class u implements InputChannelCompat.InputEventListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ TouchInteractionService f17314a;

    public u(TouchInteractionService touchInteractionService) {
        this.f17314a = touchInteractionService;
    }

    @Override // com.android.systemui.shared.system.InputChannelCompat.InputEventListener
    public final void onInputEvent(InputEvent inputEvent) {
        gi.k.m(inputEvent, "ev");
        this.f17314a.b().onInputEvent(0, inputEvent);
    }
}
