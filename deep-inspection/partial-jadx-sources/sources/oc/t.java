package oc;

import android.content.Context;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.ui.common.util.TaskbarUtil;
import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public abstract class t implements Factory {
    public static s a(Context context, HoneySharedData honeySharedData, HoneyDataSource honeyDataSource, BackgroundUtils backgroundUtils, CoverSyncHelper coverSyncHelper, TaskbarUtil taskbarUtil) {
        return new s(context, honeySharedData, honeyDataSource, backgroundUtils, coverSyncHelper, taskbarUtil);
    }
}
