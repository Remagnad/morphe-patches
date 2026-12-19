package com.android.homescreen.easyWidget;

import android.content.Context;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.sdk.source.PreferenceDataSource;
import dagger.hilt.android.EntryPointAccessors;
import gl.t;
import javax.inject.Provider;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class a extends k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ EasyModeWidgetProvider f4755e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(EasyModeWidgetProvider easyModeWidgetProvider) {
        super(0);
        this.f4755e = easyModeWidgetProvider;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        EntryPointAccessors entryPointAccessors = EntryPointAccessors.INSTANCE;
        Context context = this.f4755e.f4737a;
        if (context == null) {
            gi.k.Z("context");
            throw null;
        }
        Object obj = ((t) ((EasyModeWidgetProvider.a) EntryPointAccessors.fromApplication(context, EasyModeWidgetProvider.a.class))).l0().get(HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME);
        if (obj != null) {
            return (PreferenceDataSource) ((Provider) obj).get();
        }
        throw new IllegalArgumentException("Required value was null.".toString());
    }
}
