package w4;

import android.service.notification.StatusBarNotification;
import com.android.launcher3.notification.NotificationListener;
import com.honeyspace.common.constants.ParserConstants;
import java.util.ArrayList;
import java.util.List;
import kotlin.jvm.internal.k;
import mm.n;
import nm.j;

/* JADX INFO: loaded from: classes.dex */
public final class b extends k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24669e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ NotificationListener f24670h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ b(NotificationListener notificationListener, int i6) {
        super(1);
        this.f24669e = i6;
        this.f24670h = notificationListener;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        int i6 = this.f24669e;
        NotificationListener notificationListener = this.f24670h;
        switch (i6) {
            case 0:
                String str = (String) obj;
                gi.k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
                boolean z2 = NotificationListener.f4831k;
                List listA1 = j.a1(notificationListener.b());
                ArrayList arrayList = new ArrayList();
                for (Object obj2 : listA1) {
                    StatusBarNotification statusBarNotification = (StatusBarNotification) obj2;
                    if (gi.k.d(str, statusBarNotification.getPackageName()) && !notificationListener.d(statusBarNotification)) {
                        arrayList.add(obj2);
                    }
                }
                return arrayList;
            default:
                String str2 = (String) obj;
                gi.k.m(str2, "it");
                notificationListener.cancelNotification(str2);
                return n.f17980a;
        }
    }
}
