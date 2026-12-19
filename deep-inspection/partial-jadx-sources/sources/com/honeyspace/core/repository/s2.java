package com.honeyspace.core.repository;

import android.content.Context;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.List;
import java.util.Map;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class s2 implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final HoneyDataSource f6126e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f6127h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CoroutineScope f6128i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f6129j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Map f6130k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final List f6131l;

    @Inject
    public s2(HoneyDataSource honeyDataSource, @ApplicationContext Context context, CoroutineScope coroutineScope, HoneySpaceInfo honeySpaceInfo) {
        List listO;
        gi.k.m(honeyDataSource, "honeyDataSource");
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        gi.k.m(honeySpaceInfo, "spaceInfo");
        this.f6126e = honeyDataSource;
        this.f6127h = context;
        this.f6128i = coroutineScope;
        this.f6129j = "SpaceDataValidator";
        boolean zIsHomeOnlySpace = honeySpaceInfo.isHomeOnlySpace();
        nm.o oVar = nm.o.f18313e;
        this.f6130k = zIsHomeOnlySpace ? nm.u.u0(new mm.f(HoneyType.HOME_SCREEN.getType(), uh.a.P(HoneyType.WORKSPACE.getType(), HoneyType.HOTSEAT.getType())), new mm.f(HoneyType.FINDER.getType(), oVar)) : nm.u.u0(new mm.f(HoneyType.HOME_SCREEN.getType(), uh.a.P(HoneyType.WORKSPACE.getType(), HoneyType.HOTSEAT.getType())), new mm.f(HoneyType.APP_SCREEN.getType(), uh.a.O(HoneyType.APPLIST.getType())), new mm.f(HoneyType.FINDER.getType(), oVar));
        if (Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME()) {
            DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
            listO = uh.a.P(companion.getDISPLAY_MAIN(), companion.getDISPLAY_COVER());
        } else {
            listO = uh.a.O(DeviceStatusSource.Companion.getDISPLAY_MAIN());
        }
        this.f6131l = listO;
    }

    public final void a(String str) {
        LogTagBuildersKt.infoToFile$default(this, this.f6127h, this.f6128i, str, null, 8, null);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f6129j;
    }
}
