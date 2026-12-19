package k8;

import android.content.ComponentName;
import android.graphics.Bitmap;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.source.entity.IconState;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class a implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ComponentName f16180e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f16181h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final HoneySystemSource f16182i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f16183j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Bitmap f16184k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f16185l;

    public a(ComponentName componentName, String str, String str2, HoneySystemSource honeySystemSource) {
        k.m(honeySystemSource, "honeySystemSource");
        this.f16180e = componentName;
        this.f16181h = str;
        this.f16182i = honeySystemSource;
        this.f16183j = "DenyListIconInfo";
        IconState iconState = IconState.SMARTSWITCH_DENYLIST_ICON_NONE_STORE;
        this.f16185l = iconState.getState();
        this.f16185l = k.d(str2, "galaxy store") ? IconState.SMARTSWITCH_DENYLIST_ICON_GALAXY_STORE.getState() : k.d(str2, "playstore") ? IconState.SMARTSWITCH_DENYLIST_ICON_PLAY_STORE.getState() : iconState.getState();
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f16183j;
    }
}
