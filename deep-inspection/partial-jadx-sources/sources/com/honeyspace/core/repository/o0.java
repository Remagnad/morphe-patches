package com.honeyspace.core.repository;

import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;

/* JADX INFO: loaded from: classes.dex */
public final class o0 extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f6040e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ String f6041h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ UserHandle f6042i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ o0(String str, UserHandle userHandle, int i6) {
        super(1);
        this.f6040e = i6;
        this.f6041h = str;
        this.f6042i = userHandle;
    }

    public final Boolean invoke(ComponentKey componentKey) {
        int i6 = this.f6040e;
        UserHandle userHandle = this.f6042i;
        String str = this.f6041h;
        switch (i6) {
            case 0:
                gi.k.m(componentKey, "it");
                return Boolean.valueOf(componentKey.equalsTo(str, userHandle));
            case 1:
                gi.k.m(componentKey, "it");
                return Boolean.valueOf(componentKey.equalsTo(str, userHandle));
            default:
                gi.k.m(componentKey, "it");
                return Boolean.valueOf(gi.k.d(componentKey.getComponentName().getPackageName(), str) && gi.k.d(componentKey.getUser(), userHandle));
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        int i6 = this.f6040e;
        UserHandle userHandle = this.f6042i;
        String str = this.f6041h;
        switch (i6) {
            case 0:
                return invoke((ComponentKey) obj);
            case 1:
                return invoke((ComponentKey) obj);
            case 2:
                return invoke((ComponentKey) obj);
            case 3:
                LauncherActivityInfo launcherActivityInfo = (LauncherActivityInfo) obj;
                gi.k.m(launcherActivityInfo, "info");
                return Boolean.valueOf(gi.k.d(launcherActivityInfo.getComponentName().getPackageName(), str) && gi.k.d(launcherActivityInfo.getUser(), userHandle));
            default:
                od.a aVar = (od.a) obj;
                gi.k.m(aVar, ParserConstants.TAG_ITEM);
                AppItem appItem = aVar.f18927a;
                return Boolean.valueOf(gi.k.d(appItem.getComponent().getPackageName(), str) && gi.k.d(appItem.getComponent().getUser(), userHandle));
        }
    }
}
