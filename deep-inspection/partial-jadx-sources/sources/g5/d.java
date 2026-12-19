package g5;

import android.app.ActivityManager;
import android.app.IApplicationThread;
import android.app.PendingIntent;
import android.content.Intent;
import android.os.Bundle;
import android.os.IInterface;
import android.view.IRecentsAnimationRunner;
import com.android.wm.shell.util.GroupedRecentTaskInfo;

/* JADX INFO: loaded from: classes.dex */
public interface d extends IInterface {
    void F(g gVar);

    GroupedRecentTaskInfo[] J(int i6, int i10, int i11);

    ActivityManager.RunningTaskInfo[] P(int i6);

    void S(PendingIntent pendingIntent, Intent intent, Bundle bundle, IApplicationThread iApplicationThread, IRecentsAnimationRunner iRecentsAnimationRunner);

    void d(j jVar);

    void y(g gVar);
}
