package com.honeyspace.core.repository;

import android.content.ContentResolver;
import android.content.Context;
import android.os.SemSystemProperties;
import android.provider.Settings;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.samsung.android.lib.episode.EternalContract;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.util.concurrent.ConcurrentHashMap;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.SharingStarted;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class g0 implements GlobalSettingsDataSource, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CoroutineScope f5940e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f5941h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ContentResolver f5942i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ConcurrentHashMap f5943j;

    @Inject
    public g0(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        this.f5940e = coroutineScope;
        this.f5941h = "GlobalSettingDataSourceImpl";
        this.f5943j = new ConcurrentHashMap();
        ContentResolver contentResolver = context.getContentResolver();
        gi.k.l(contentResolver, "context.contentResolver");
        this.f5942i = contentResolver;
        CommonSettingsDataSource.Constants constants = CommonSettingsDataSource.Constants.INSTANCE;
        Integer num = (Integer) get(constants.getKEY_GLOBAL_SETTING_PORTRAIT_MODE()).getValue();
        if (num != null && num.intValue() == 1) {
            String str = SemSystemProperties.get("ro.build.characteristics");
            gi.k.l(str, "get(\"ro.build.characteristics\")");
            if (dn.n.h0(str, EternalContract.DEVICE_TYPE_TABLET, false)) {
                put(constants.getKEY_GLOBAL_SETTING_PORTRAIT_MODE(), 0);
            }
        }
    }

    public static Object b(String str, SettingsKey.Data data) {
        Float fValueOf;
        int i6 = z.f6194b[data.ordinal()];
        if (i6 == 1) {
            Integer numE0 = dn.l.e0(str);
            if (numE0 != null) {
                return numE0;
            }
        } else if (i6 != 2) {
            if (i6 != 3) {
                throw new androidx.fragment.app.y();
            }
            gi.k.m(str, "<this>");
            try {
                dn.f fVar = dn.g.f9115a;
                fVar.getClass();
                fValueOf = fVar.f9114e.matcher(str).matches() ? Float.valueOf(Float.parseFloat(str)) : null;
            } catch (NumberFormatException unused) {
            }
            if (fValueOf != null) {
                return fValueOf;
            }
        } else if (str instanceof Object) {
            return str;
        }
        return null;
    }

    public final String a(SettingsKey.Type type, String str) {
        int i6 = z.f6193a[type.ordinal()];
        ContentResolver contentResolver = this.f5942i;
        if (i6 == 1) {
            return Settings.Global.getString(contentResolver, str);
        }
        if (i6 == 2) {
            return Settings.Secure.getString(contentResolver, str);
        }
        if (i6 == 3) {
            return Settings.System.getString(contentResolver, str);
        }
        throw new IllegalArgumentException("Invalid SettingsTable: " + type);
    }

    @Override // com.honeyspace.sdk.source.GlobalSettingsDataSource
    public final StateFlow get(SettingsKey settingsKey) {
        Object def;
        gi.k.m(settingsKey, "key");
        ConcurrentHashMap concurrentHashMap = this.f5943j;
        Object objStateIn = concurrentHashMap.get(settingsKey);
        if (objStateIn == null) {
            SettingsKey.Type type = settingsKey.getType();
            String name = settingsKey.getName();
            Flow flowCallbackFlow = FlowKt.callbackFlow(new c0(this, type, name, null));
            SharingStarted.Companion companion = SharingStarted.Companion;
            SharingStarted eagerly = companion.getEagerly();
            String strA = a(type, name);
            CoroutineScope coroutineScope = this.f5940e;
            StateFlow stateFlowStateIn = FlowKt.stateIn(flowCallbackFlow, coroutineScope, eagerly, strA);
            Flow flowOnEach = FlowKt.onEach(new f0(stateFlowStateIn, this, settingsKey), new a0(this, settingsKey, null));
            SharingStarted eagerly2 = companion.getEagerly();
            String str = (String) stateFlowStateIn.getValue();
            if (str == null || (def = b(str, settingsKey.getDataType())) == null) {
                def = settingsKey.getDef();
            }
            objStateIn = FlowKt.stateIn(flowOnEach, coroutineScope, eagerly2, def);
            Object objPutIfAbsent = concurrentHashMap.putIfAbsent(settingsKey, objStateIn);
            if (objPutIfAbsent != null) {
                objStateIn = objPutIfAbsent;
            }
        }
        gi.k.k(objStateIn, "null cannot be cast to non-null type kotlinx.coroutines.flow.StateFlow<T of com.honeyspace.core.repository.GlobalSettingsDataSourceImpl.get?>");
        return (StateFlow) objStateIn;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f5941h;
    }

    @Override // com.honeyspace.sdk.source.GlobalSettingsDataSource
    public final void put(SettingsKey settingsKey, Object obj) {
        gi.k.m(settingsKey, "key");
        SettingsKey.Type type = settingsKey.getType();
        String name = settingsKey.getName();
        String string = obj != null ? obj.toString() : null;
        int i6 = z.f6193a[type.ordinal()];
        ContentResolver contentResolver = this.f5942i;
        if (i6 == 1) {
            Settings.Global.putString(contentResolver, name, string != null ? string.toString() : null);
        } else if (i6 == 2) {
            Settings.Secure.putString(contentResolver, name, string != null ? string.toString() : null);
        } else {
            if (i6 != 3) {
                return;
            }
            Settings.System.putString(contentResolver, name, string != null ? string.toString() : null);
        }
    }
}
