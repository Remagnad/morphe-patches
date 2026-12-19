package lf;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Process;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.SemWrapper;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.entity.ItemData;
import com.honeyspace.sdk.database.field.ContainerType;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.model.WorkProfileStringCache;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.Map;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneyDataSource f16887e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final IconItemDataCreator f16888h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final WorkProfileStringCache f16889i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f16890j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final SharedPreferences f16891k;

    @Inject
    public a0(@ApplicationContext Context context, HoneyDataSource honeyDataSource, IconItemDataCreator iconItemDataCreator, WorkProfileStringCache workProfileStringCache) {
        gi.k.m(context, "context");
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(iconItemDataCreator, "iconItemDataCreator");
        gi.k.m(workProfileStringCache, "workProfileStringCache");
        this.f16887e = honeyDataSource;
        this.f16888h = iconItemDataCreator;
        this.f16889i = workProfileStringCache;
        this.f16890j = "WorkProfileFolder";
        SharedPreferences sharedPreferences = context.getSharedPreferences("com.sec.android.app.launcher.prefs.manageduser", 0);
        gi.k.l(sharedPreferences, "context.getSharedPrefere…ontext.MODE_PRIVATE\n    )");
        this.f16891k = sharedPreferences;
    }

    public static boolean b(UserHandle userHandle) {
        gi.k.m(userHandle, "user");
        return (gi.k.d(Process.myUserHandle(), userHandle) || SemWrapper.INSTANCE.isDualAppId(UserHandleWrapper.INSTANCE.getIdentifier(userHandle))) ? false : true;
    }

    public final void a(AppItem appItem, int i6, Map map) {
        gi.k.m(appItem, "appItem");
        gi.k.m(map, "workFolderChildren");
        int size = map.size();
        ItemData itemData = new ItemData(appItem.getId(), ItemType.APP, String.valueOf(appItem.getLabel().getValue()), null, appItem.getComponent().toStringWithoutUserInfo(), 0, null, null, null, 0, 0, appItem.getComponent().getUserId(), 0, null, 0, 0, size, null, 0, 0, ContainerType.FOLDER, i6, 0.0f, 0.0f, 0.0f, null, 0, 131004392, null);
        map.put(appItem, Integer.valueOf(size));
        this.f16887e.insertItem(itemData);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16890j;
    }
}
