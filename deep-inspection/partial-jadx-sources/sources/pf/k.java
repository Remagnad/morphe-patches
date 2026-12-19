package pf;

import android.content.Context;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragTriggerType;
import com.honeyspace.ui.common.drag.OtherType;
import com.honeyspace.ui.common.model.StatusLoggingHelper;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f20136e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f20137h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CommonSettingsDataSource f20138i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final DeviceStatusSource f20139j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final PreferenceDataSource f20140k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final SALogging f20141l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final StatusLoggingHelper f20142m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f20143n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public um.a f20144o;

    @Inject
    public k(@ApplicationContext Context context, CoroutineScope coroutineScope, CommonSettingsDataSource commonSettingsDataSource, DeviceStatusSource deviceStatusSource, PreferenceDataSource preferenceDataSource, SALogging sALogging, StatusLoggingHelper statusLoggingHelper) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "honeySpaceScope");
        gi.k.m(commonSettingsDataSource, "commonSettingsDataSource");
        gi.k.m(deviceStatusSource, "deviceStatusSource");
        gi.k.m(preferenceDataSource, "preferenceDataSource");
        gi.k.m(sALogging, "saLogging");
        gi.k.m(statusLoggingHelper, "statusLoggingHelper");
        this.f20136e = context;
        this.f20137h = coroutineScope;
        this.f20138i = commonSettingsDataSource;
        this.f20139j = deviceStatusSource;
        this.f20140k = preferenceDataSource;
        this.f20141l = sALogging;
        this.f20142m = statusLoggingHelper;
        this.f20143n = "WorkspaceSALoggingHelper";
        FlowKt.launchIn(FlowKt.onEach(sALogging.getStatusLoggingEvent(), new i(this, null)), coroutineScope);
    }

    public static String a(ArrayList arrayList) {
        StringBuilder sb2 = new StringBuilder();
        if (arrayList.size() > 0) {
            sb2.append((String) arrayList.get(0));
            int size = arrayList.size();
            for (int i6 = 1; i6 < size; i6++) {
                sb2.append(", ");
                sb2.append((String) arrayList.get(i6));
            }
        }
        String string = sb2.toString();
        gi.k.l(string, "StringBuilder().apply {\n…   }\n        }.toString()");
        return string;
    }

    public static void e(k kVar, String str, String str2, long j10, String str3, LinkedHashMap linkedHashMap, int i6) {
        if ((i6 & 4) != 0) {
            j10 = -1;
        }
        long j11 = j10;
        if ((i6 & 8) != 0) {
            str3 = "";
        }
        String str4 = str3;
        if ((i6 & 16) != 0) {
            linkedHashMap = new LinkedHashMap();
        }
        kVar.f20141l.insertEventLog(kVar.f20136e, str, str2, j11, str4, linkedHashMap);
    }

    public static void f(k kVar, String str, int i6, String str2, int i10) {
        if ((i10 & 2) != 0) {
            i6 = -1;
        }
        int i11 = i6;
        if ((i10 & 4) != 0) {
            str2 = "";
        }
        SALogging.insertStatusLog$default(kVar.f20141l, kVar.f20136e, str, i11, str2, false, 16, null);
    }

    public final void b(DragInfo dragInfo, boolean z2) {
        String str;
        boolean z3 = dragInfo.from(AppScreen.OpenFolder.INSTANCE) || dragInfo.from(HoneyType.APPLIST);
        boolean zFrom = dragInfo.from(OtherType.ADD_ITEM);
        if (z3 || zFrom) {
            boolean z9 = dragInfo.getFromType().getDragTriggerType() == DragTriggerType.FROM_GUIDE;
            boolean z10 = dragInfo.getDragItems().size() == 1;
            if (zFrom) {
                str = SALogging.Constants.Event.ADD_SHORTCUT_PINNING_POPUP_LONG_PRESS;
            } else if (z9) {
                str = z10 ? SALogging.Constants.Event.ADD_SHORTCUT_DRAGNDROP_SINGLE_ITEM_MANUAL : SALogging.Constants.Event.ADD_SHORTCUT_DRAGNDROP_MULTIPLE_ITEM_MANUAL;
            } else {
                str = z10 ? SALogging.Constants.Event.ADD_SHORTCUT_LONG_PRESS_SINGLE_ITEM : SALogging.Constants.Event.ADD_SHORTCUT_LONG_PRESS_MULTIPLE_ITEM;
            }
            c(str, z2);
        }
    }

    public final void c(String str, boolean z2) {
        e(this, SALogging.Constants.Screen.HOME_PAGE, str, 0L, z2 ? "1" : "2", null, 20);
    }

    public final void d(boolean z2) {
        e(this, SALogging.Constants.Screen.HOME_PAGE, SALogging.Constants.Event.CREATE_STACK, 0L, z2 ? "2" : "1", null, 20);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f20143n;
    }
}
