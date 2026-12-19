package vc;

import android.content.Context;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public abstract class j implements Factory {
    public static i a(Context context, sf.e eVar, SystemUiProxy systemUiProxy, HoneySystemController honeySystemController, HoneySharedData honeySharedData, sf.d dVar, RecentStyler recentStyler) {
        return new i(context, eVar, systemUiProxy, honeySystemController, honeySharedData, dVar, recentStyler);
    }
}
