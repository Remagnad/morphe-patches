package ta;

import android.content.Context;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.entity.EneterAppscreenMethod;
import com.honeyspace.sdk.source.entity.SettingsKey;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.LinkedHashMap;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final SettingsKey f22951e = new SettingsKey(SettingsKey.Type.SYSTEM, "accelerometer_rotation", SettingsKey.Data.INT, 0);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f22952a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SALogging f22953b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public EneterAppscreenMethod f22954c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public HoneyState f22955d;

    @Inject
    public d(@ApplicationContext Context context, SALogging sALogging) {
        gi.k.m(context, "context");
        gi.k.m(sALogging, "saLogging");
        this.f22952a = context;
        this.f22953b = sALogging;
        this.f22955d = AppScreen.Normal.INSTANCE;
    }

    public final void a(int i6) {
        com.honeyspace.ui.common.parser.a.u(i6, "method");
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        linkedHashMap.put("det", i4.e.b(i6));
        EneterAppscreenMethod eneterAppscreenMethod = this.f22954c;
        if (eneterAppscreenMethod != null) {
            String method = eneterAppscreenMethod.getMethod();
            if (method == null) {
                method = "";
            }
            linkedHashMap.put(SALogging.Constants.Detail.KEY_METHOD, method.concat(i4.e.d(i6)));
        }
        SALogging.insertEventLog$default(this.f22953b, this.f22952a, SALogging.Constants.Screen.APPS_PAGE, SALogging.Constants.Event.ENTER_HOME, 0L, null, linkedHashMap, 24, null);
        this.f22954c = null;
    }

    public final void b(String str, String str2, String str3) {
        gi.k.m(str3, "detail");
        SALogging.insertEventLog$default(this.f22953b, this.f22952a, str, str2, 0L, str3, null, 40, null);
    }
}
