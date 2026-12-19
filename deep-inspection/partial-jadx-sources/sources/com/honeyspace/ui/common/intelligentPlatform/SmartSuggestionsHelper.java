package com.honeyspace.ui.common.intelligentPlatform;

import android.content.ContentProviderClient;
import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.util.Log;
import com.honeyspace.common.di.HoneySpaceScoped;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import dagger.hilt.android.qualifiers.ApplicationContext;
import gg.b;
import gi.k;
import javax.inject.Inject;
import kotlin.jvm.internal.f;
import oc.a;

/* JADX INFO: loaded from: classes2.dex */
@HoneySpaceScoped
public final class SmartSuggestionsHelper implements LogTag {
    private static final String AUTHORITY = "com.samsung.android.app.deepsky.DeepSkyQuery.provider";
    public static final Companion Companion = new Companion(null);
    private static final String GET_SMART_SUGGESTIONS_ENABLED = "get_smart_suggestions_enabled";
    private static final String KEY_SMART_SUGGESTIONS_ENABLED = "smart_suggestions_enabled";
    public static final String SMART_SUGGESTIONS_PACKAGE = "com.samsung.android.smartsuggestions";
    private final Uri DEEP_SKY_URI;
    private final Context context;
    private final String tag;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    @Inject
    public SmartSuggestionsHelper(@ApplicationContext Context context) {
        k.m(context, "context");
        this.context = context;
        this.tag = "SmartSuggestionsHelper";
        this.DEEP_SKY_URI = Uri.parse("content://com.samsung.android.app.deepsky.DeepSkyQuery.provider");
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.tag;
    }

    public final boolean isIndividualAutoRotationEnabled(Context context, int i6) {
        k.m(context, "context");
        a aVar = yf.a.f26112d;
        Context applicationContext = context.getApplicationContext();
        k.l(applicationContext, "context.applicationContext");
        gg.a aVar2 = (gg.a) aVar.G(applicationContext).f26115b.getValue();
        if (aVar2 == null) {
            LogTagBuildersKt.info(this, "widgetRotation is null");
            return false;
        }
        b bVar = (b) aVar2;
        Log.i("WidgetRotationImpl", k.U(Integer.valueOf(i6), "isEnabled "));
        bVar.f12211b.getClass();
        Bundle bundle = new Bundle();
        bundle.putInt("smartWidgetIdKey", i6);
        Bundle bundleB = ((zf.b) bVar.f12210a).b(bundle, "isEnabled");
        boolean z2 = bundleB != null ? bundleB.getBoolean("result_widget_focus") : false;
        LogTagBuildersKt.info(this, "isIndividualAutoRotationEnabled : " + z2 + ", id : " + i6);
        return z2;
    }

    public final boolean isSmartSuggestionsEnabled(Context context) {
        k.m(context, "context");
        try {
            ContentProviderClient contentProviderClientAcquireUnstableContentProviderClient = context.getContentResolver().acquireUnstableContentProviderClient(this.DEEP_SKY_URI);
            k.j(contentProviderClientAcquireUnstableContentProviderClient);
            Bundle bundleCall = contentProviderClientAcquireUnstableContentProviderClient.call(GET_SMART_SUGGESTIONS_ENABLED, null, null);
            if (bundleCall != null) {
                boolean z2 = bundleCall.getBoolean(KEY_SMART_SUGGESTIONS_ENABLED, false);
                LogTagBuildersKt.info(this, "isSmartSuggestionsEnabled : " + z2);
                return z2;
            }
        } catch (Exception e3) {
            LogTagBuildersKt.info(this, "Error isSmartSuggestionsEnabled: " + e3.getMessage());
        }
        return false;
    }

    public final boolean isSmartSuggestionsSupported(Context context) {
        k.m(context, "context");
        if (context.getContentResolver().acquireUnstableContentProviderClient(this.DEEP_SKY_URI) != null) {
            return true;
        }
        LogTagBuildersKt.info(this, "isSmartSuggestionsSupported: Unknown URL " + this.DEEP_SKY_URI);
        return false;
    }
}
