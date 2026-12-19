package com.samsung.android.rubin.sdk.module.inferenceengine.place.pattern;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;
import android.database.Cursor;
import android.net.Uri;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.RunestoneBroadcastReceiver;
import com.samsung.android.rubin.sdk.common.RunestoneLogger;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.module.inferenceengine.common.GeneralQuery;
import com.samsung.android.rubin.sdk.module.inferenceengine.place.model.CountryMappingInfo;
import com.samsung.android.rubin.sdk.module.inferenceengine.place.model.PlaceCategory;
import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;
import k9.c;
import nm.m;
import rg.k;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.0")
public final class V30PlacePatternModule extends V22PlacePatternModule {
    private final List<Uri> uris = m.P0(a.O(k.f21717a), super.getUris());

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.pattern.V10PlacePatternModule, com.samsung.android.rubin.sdk.module.inferenceengine.place.pattern.PlacePatternModule
    public ApiResult<List<CountryMappingInfo>, CommonCode> getAllCountryMappingInfo() throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = k.f21717a;
        Cursor cursorB = w1.a.b(uri, "CONTENT_URI", generalQuery, uri, null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = CountryMappingInfo.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = CountryMappingInfo.class.getConstructor(new Class[0]);
        if (cursorB != null) {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorB)) {
                    runestoneLogger.d("Cursor count: " + cursorB.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            gi.k.l(declaredFields, "fields");
                            int length = declaredFields.length;
                            int i10 = i6;
                            while (i6 < length) {
                                Field field = declaredFields[i6];
                                boolean z2 = true;
                                field.setAccessible(true);
                                ContractKey contractKey = (ContractKey) field.getAnnotation(ContractKey.class);
                                ContractMapper contractMapper = (ContractMapper) field.getAnnotation(ContractMapper.class);
                                Class<? extends ContractMapperInterface<?, ?>> clsValue = contractMapper != null ? contractMapper.value() : null;
                                ContractMapperInterface<?, ?> contractMapperInterfaceNewInstance = (clsValue == null || (constructor = clsValue.getConstructor(new Class[i10])) == null) ? null : constructor.newInstance(new Object[i10]);
                                if (contractKey != null) {
                                    try {
                                        String strKey = contractKey.key();
                                        if (strKey != null) {
                                            Class<?> type = field.getType();
                                            gi.k.l(type, "field.type");
                                            if (contractMapperInterfaceNewInstance == null) {
                                                contractMapperInterfaceNewInstance = null;
                                            }
                                            Object obj = CursorExtendFunctionsKt.get(cursorB, strKey, type, contractMapperInterfaceNewInstance);
                                            if (obj != null) {
                                                field.set(objNewInstance, obj);
                                            }
                                        }
                                    } catch (IllegalArgumentException e3) {
                                        runestoneLogger.e("Cursor parsing error -> " + e3.getMessage() + " for " + field.getName());
                                        if (!contractKey.isMandatory()) {
                                            z2 = false;
                                        }
                                        if (z2) {
                                            ApiResult.ERROR error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                                            c.l(cursorB, null);
                                            return error;
                                        }
                                        try {
                                            throw th;
                                        } catch (Throwable th2) {
                                            c.l(cursorB, th);
                                            throw th2;
                                        }
                                    }
                                }
                                i6++;
                                i10 = 0;
                            }
                            arrayList.add(objNewInstance);
                            if (!cursorB.moveToNext()) {
                                break;
                            }
                            i6 = 0;
                        } catch (Exception e10) {
                            runestoneLogger.e("Uncaught exception occurred while parse cursor : " + e10);
                            e10.printStackTrace();
                            ApiResult.ERROR error2 = new ApiResult.ERROR(companion.getResultNotDefinedError());
                            c.l(cursorB, null);
                            return error2;
                        }
                    }
                }
                c.l(cursorB, null);
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return new ApiResult.SUCCESS(arrayList, companion);
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0142  */
    /* JADX WARN: Code duplicated, block: B:53:0x0152  */
    /* JADX WARN: Code duplicated, block: B:54:0x0159  */
    /* JADX WARN: Code duplicated, block: B:55:0x016e  */
    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.pattern.V10PlacePatternModule, com.samsung.android.rubin.sdk.module.inferenceengine.place.pattern.PlacePatternModule
    public ApiResult<CountryMappingInfo, CommonCode> getCountryMappingInfo(long j10) throws NoSuchMethodException {
        ApiResult error;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        ApiResult<CountryMappingInfo, CommonCode> error2;
        int i6 = 0;
        String[] strArr = {String.valueOf(j10)};
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = k.f21717a;
        gi.k.l(uri, "CONTENT_URI");
        Cursor cursorQuery = InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri, null, "place_id = ?", strArr, "_id DESC");
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = CountryMappingInfo.class.getDeclaredFields();
        Constructor constructor2 = CountryMappingInfo.class.getConstructor(new Class[0]);
        if (cursorQuery == null) {
            error = new ApiResult.SUCCESS(arrayList, companion);
        } else {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorQuery)) {
                    runestoneLogger.d("Cursor count: " + cursorQuery.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            gi.k.l(declaredFields, "fields");
                            int length = declaredFields.length;
                            int i10 = i6;
                            while (true) {
                                if (i10 < length) {
                                    Field field = declaredFields[i10];
                                    field.setAccessible(true);
                                    ContractKey contractKey = (ContractKey) field.getAnnotation(ContractKey.class);
                                    ContractMapper contractMapper = (ContractMapper) field.getAnnotation(ContractMapper.class);
                                    Class<? extends ContractMapperInterface<?, ?>> clsValue = contractMapper != null ? contractMapper.value() : null;
                                    ContractMapperInterface<?, ?> contractMapperInterfaceNewInstance = (clsValue == null || (constructor = clsValue.getConstructor(new Class[i6])) == null) ? null : constructor.newInstance(new Object[i6]);
                                    if (contractKey != null) {
                                        try {
                                            String strKey = contractKey.key();
                                            if (strKey != null) {
                                                Class<?> type = field.getType();
                                                gi.k.l(type, "field.type");
                                                if (contractMapperInterfaceNewInstance == null) {
                                                    contractMapperInterfaceNewInstance = null;
                                                }
                                                Object obj = CursorExtendFunctionsKt.get(cursorQuery, strKey, type, contractMapperInterfaceNewInstance);
                                                if (obj != null) {
                                                    field.set(objNewInstance, obj);
                                                }
                                            }
                                        } catch (IllegalArgumentException e3) {
                                            runestoneLogger.e("Cursor parsing error -> " + e3.getMessage() + " for " + field.getName());
                                            if (contractKey.isMandatory()) {
                                                error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                                                c.l(cursorQuery, null);
                                            }
                                            if (error instanceof ApiResult.SUCCESS) {
                                                error2 = new ApiResult.ERROR<>(error.getCode());
                                            } else {
                                                if (((List) error.toSuccess().getData()).isEmpty()) {
                                                    return new ApiResult.SUCCESS(null, companion);
                                                }
                                                error2 = new ApiResult.SUCCESS<>(((List) error.toSuccess().getData()).get(0), companion);
                                            }
                                            return error2;
                                        }
                                    }
                                    i10++;
                                    i6 = 0;
                                } else {
                                    arrayList.add(objNewInstance);
                                    if (cursorQuery.moveToNext()) {
                                        i6 = 0;
                                    }
                                }
                            }
                        } catch (Exception e10) {
                            runestoneLogger.e("Uncaught exception occurred while parse cursor : " + e10);
                            e10.printStackTrace();
                            error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                            c.l(cursorQuery, null);
                        }
                    }
                }
                c.l(cursorQuery, null);
                error = new ApiResult.SUCCESS(arrayList, companion);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorQuery, th2);
                    throw th3;
                }
            }
        }
        if (error instanceof ApiResult.SUCCESS) {
            error2 = new ApiResult.ERROR<>(error.getCode());
        } else {
            if (((List) error.toSuccess().getData()).isEmpty()) {
                return new ApiResult.SUCCESS(null, companion);
            }
            error2 = new ApiResult.SUCCESS<>(((List) error.toSuccess().getData()).get(0), companion);
        }
        return error2;
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.pattern.V22PlacePatternModule, com.samsung.android.rubin.sdk.module.inferenceengine.place.pattern.V10PlacePatternModule, com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.pattern.V10PlacePatternModule, com.samsung.android.rubin.sdk.module.inferenceengine.place.pattern.PlacePatternModule
    public ApiResult<BroadcastReceiver, CommonCode> registerCountryMappingListener(um.a aVar) {
        RunestoneBroadcastReceiver runestoneBroadcastReceiverE = w1.a.e(aVar, "onReceived", aVar);
        IntentFilter intentFilterA = w1.a.a("android.intent.action.PROVIDER_CHANGED", "content", "com.samsung.android.rubin.persona.placepattern", null);
        intentFilterA.addDataPath("/country_mapping.*", 2);
        ((Context) getCtx().mo181invoke()).registerReceiver(runestoneBroadcastReceiverE, intentFilterA);
        return new ApiResult.SUCCESS(runestoneBroadcastReceiverE, CommonCode.Companion);
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0149  */
    /* JADX WARN: Code duplicated, block: B:53:0x0159  */
    /* JADX WARN: Code duplicated, block: B:54:0x0160  */
    /* JADX WARN: Code duplicated, block: B:55:0x0175  */
    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.pattern.V10PlacePatternModule, com.samsung.android.rubin.sdk.module.inferenceengine.place.pattern.PlacePatternModule
    public ApiResult<CountryMappingInfo, CommonCode> getCountryMappingInfo(PlaceCategory placeCategory) throws NoSuchMethodException {
        ApiResult error;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        ApiResult<CountryMappingInfo, CommonCode> error2;
        gi.k.m(placeCategory, "placeCategory");
        int i6 = 0;
        String[] strArr = {placeCategory.toString()};
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = k.f21717a;
        gi.k.l(uri, "CONTENT_URI");
        Cursor cursorQuery = InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri, null, "place_category = ?", strArr, "_id DESC");
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = CountryMappingInfo.class.getDeclaredFields();
        Constructor constructor2 = CountryMappingInfo.class.getConstructor(new Class[0]);
        if (cursorQuery != null) {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorQuery)) {
                    runestoneLogger.d("Cursor count: " + cursorQuery.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            gi.k.l(declaredFields, "fields");
                            int length = declaredFields.length;
                            int i10 = i6;
                            while (true) {
                                if (i10 < length) {
                                    Field field = declaredFields[i10];
                                    field.setAccessible(true);
                                    ContractKey contractKey = (ContractKey) field.getAnnotation(ContractKey.class);
                                    ContractMapper contractMapper = (ContractMapper) field.getAnnotation(ContractMapper.class);
                                    Class<? extends ContractMapperInterface<?, ?>> clsValue = contractMapper != null ? contractMapper.value() : null;
                                    ContractMapperInterface<?, ?> contractMapperInterfaceNewInstance = (clsValue == null || (constructor = clsValue.getConstructor(new Class[i6])) == null) ? null : constructor.newInstance(new Object[i6]);
                                    if (contractKey != null) {
                                        try {
                                            String strKey = contractKey.key();
                                            if (strKey != null) {
                                                Class<?> type = field.getType();
                                                gi.k.l(type, "field.type");
                                                if (contractMapperInterfaceNewInstance == null) {
                                                    contractMapperInterfaceNewInstance = null;
                                                }
                                                Object obj = CursorExtendFunctionsKt.get(cursorQuery, strKey, type, contractMapperInterfaceNewInstance);
                                                if (obj != null) {
                                                    field.set(objNewInstance, obj);
                                                }
                                            }
                                        } catch (IllegalArgumentException e3) {
                                            runestoneLogger.e("Cursor parsing error -> " + e3.getMessage() + " for " + field.getName());
                                            if (contractKey.isMandatory()) {
                                                error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                                                c.l(cursorQuery, null);
                                            }
                                            if (error instanceof ApiResult.SUCCESS) {
                                                if (((List) error.toSuccess().getData()).isEmpty()) {
                                                    return new ApiResult.SUCCESS(null, companion);
                                                }
                                                error2 = new ApiResult.SUCCESS<>(((List) error.toSuccess().getData()).get(0), companion);
                                            } else {
                                                error2 = new ApiResult.ERROR<>(error.getCode());
                                            }
                                            return error2;
                                        }
                                    }
                                    i10++;
                                    i6 = 0;
                                } else {
                                    arrayList.add(objNewInstance);
                                    if (cursorQuery.moveToNext()) {
                                        i6 = 0;
                                    }
                                }
                            }
                        } catch (Exception e10) {
                            runestoneLogger.e("Uncaught exception occurred while parse cursor : " + e10);
                            e10.printStackTrace();
                            error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                            c.l(cursorQuery, null);
                        }
                    }
                }
                c.l(cursorQuery, null);
                error = new ApiResult.SUCCESS(arrayList, companion);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorQuery, th2);
                    throw th3;
                }
            }
        } else {
            error = new ApiResult.SUCCESS(arrayList, companion);
        }
        if (error instanceof ApiResult.SUCCESS) {
            if (((List) error.toSuccess().getData()).isEmpty()) {
                return new ApiResult.SUCCESS(null, companion);
            }
            error2 = new ApiResult.SUCCESS<>(((List) error.toSuccess().getData()).get(0), companion);
        } else {
            error2 = new ApiResult.ERROR<>(error.getCode());
        }
        return error2;
    }
}
