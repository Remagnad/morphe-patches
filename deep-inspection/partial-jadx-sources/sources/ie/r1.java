package ie;

import android.content.Context;
import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.gesture.GestureTouchEventTracker;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public abstract class r1 implements Factory {
    public static q1 a(Context context, HoneySharedData honeySharedData, OverviewEventHandler overviewEventHandler, sf.d dVar, sf.b bVar, sf.e eVar, sf.f fVar, GlobalSettingsDataSource globalSettingsDataSource, PreferenceDataSource preferenceDataSource, RecentStyler recentStyler, sf.a aVar, GestureTouchEventTracker gestureTouchEventTracker) {
        return new q1(context, honeySharedData, overviewEventHandler, dVar, bVar, eVar, fVar, globalSettingsDataSource, preferenceDataSource, recentStyler, aVar, gestureTouchEventTracker);
    }
}
