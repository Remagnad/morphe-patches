package li;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Message;
import android.os.Messenger;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.KeyguardManagerHelper;
import com.honeyspace.common.utils.SemWrapper;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.knox.SemPersonaManager;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gi.k;
import java.util.Iterator;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f17107e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f17108h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Messenger f17109i;

    @Inject
    public b(@ApplicationContext Context context) {
        k.m(context, "context");
        this.f17107e = context;
        this.f17108h = "AppsEdge.Multi";
        ComponentName componentName = new ComponentName("com.android.systemui", "com.android.wm.shell.splitscreen.SplitScreenProxyService");
        context.bindServiceAsUser(new Intent().setComponent(componentName), new android.support.v4.media.k(3, this), 1, UserHandle.semOf(0));
    }

    public static Message b(Intent intent, int i6) {
        Message messageObtain = Message.obtain();
        messageObtain.what = 5;
        UserHandle userHandleSemOf = SemWrapper.INSTANCE.semOf(i6);
        d dVar = new d();
        dVar.f17119g = -1;
        dVar.f17120h = intent;
        dVar.f17121i = userHandleSemOf;
        messageObtain.setData(dVar.a());
        return messageObtain;
    }

    public final Message a(String str) {
        k.m(str, "info");
        PairAppsItem pairAppsItem = new PairAppsItem(-1, null, null, null, null, null, null, null, null, null, null, null, null, str, 8190, null);
        Message messageCreateStartIntentMessage$default = PairAppsItem.createStartIntentMessage$default(pairAppsItem, false, true, 1, null);
        if (KeyguardManagerHelper.INSTANCE.isKeyguardState(this.f17107e)) {
            Iterator<PairAppsItem.PairAppChildren> it = pairAppsItem.getChildren().iterator();
            while (it.hasNext()) {
                if (SemPersonaManager.isSecureFolderId(it.next().getComponentKey().getUserId())) {
                    messageCreateStartIntentMessage$default.arg1 = AppTransitionParams.TransitionParams.CLOSING_TRANSITION_DURATION_MS;
                    break;
                }
            }
        }
        return messageCreateStartIntentMessage$default;
    }

    public final void c(Message message) {
        LogTagBuildersKt.info(this, "sendMessage() msg=" + message);
        Messenger messenger = this.f17109i;
        if (messenger != null) {
            messenger.send(message);
        }
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f17108h;
    }
}
