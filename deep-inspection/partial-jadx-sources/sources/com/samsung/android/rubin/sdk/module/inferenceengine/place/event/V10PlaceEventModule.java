package com.samsung.android.rubin.sdk.module.inferenceengine.place.event;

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
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.inferenceengine.common.GeneralQuery;
import com.samsung.android.rubin.sdk.module.inferenceengine.place.model.AltPlaceEvent;
import com.samsung.android.rubin.sdk.module.inferenceengine.place.model.CountryEvent;
import com.samsung.android.rubin.sdk.module.inferenceengine.place.model.CurrentPlaceEvent;
import com.samsung.android.rubin.sdk.module.inferenceengine.place.model.DailyLivingAreaEvent;
import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;
import gi.k;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;
import k9.c;
import mm.d;
import pg.i;
import pg.j;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "1.0")
public class V10PlaceEventModule implements PlaceEventModule {
    private final d ctx$delegate;
    private final List<Uri> uris;

    public V10PlaceEventModule() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V10PlaceEventModule$special$$inlined$inject$1.INSTANCE);
        this.uris = a.P(j.f20364a, pg.k.f20365a, i.f20363a);
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<List<AltPlaceEvent>, CommonCode> getAltPlaceEvents(long j10) {
        return new ApiResult.ERROR(CommonCode.RESULT_NOT_SUPPORTED_RUNESTONE_VERSION);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<List<CountryEvent>, CommonCode> getCountryEvents(long j10) throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        int i6 = 0;
        String[] strArr = {String.valueOf(j10)};
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = i.f20363a;
        k.l(uri, "CONTENT_URI");
        Cursor cursorQuery = InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri, null, "time >= ?", strArr, "_id ASC");
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = CountryEvent.class.getDeclaredFields();
        Constructor constructor2 = CountryEvent.class.getConstructor(new Class[0]);
        if (cursorQuery != null) {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorQuery)) {
                    runestoneLogger.d("Cursor count: " + cursorQuery.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            k.l(declaredFields, "fields");
                            int length = declaredFields.length;
                            int i10 = i6;
                            while (i10 < length) {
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
                                            k.l(type, "field.type");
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
                                            ApiResult.ERROR error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                                            c.l(cursorQuery, null);
                                            return error;
                                        }
                                        try {
                                            throw th;
                                        } catch (Throwable th2) {
                                            c.l(cursorQuery, th);
                                            throw th2;
                                        }
                                    }
                                }
                                i10++;
                                i6 = 0;
                            }
                            arrayList.add(objNewInstance);
                            if (!cursorQuery.moveToNext()) {
                                break;
                            }
                            i6 = 0;
                        } catch (Exception e10) {
                            runestoneLogger.e("Uncaught exception occurred while parse cursor : " + e10);
                            e10.printStackTrace();
                            ApiResult.ERROR error2 = new ApiResult.ERROR(companion.getResultNotDefinedError());
                            c.l(cursorQuery, null);
                            return error2;
                        }
                    }
                }
                c.l(cursorQuery, null);
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return new ApiResult.SUCCESS(arrayList, companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<List<DailyLivingAreaEvent>, CommonCode> getDailyLivingAreaEvents(long j10) throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        int i6 = 0;
        String[] strArr = {String.valueOf(j10)};
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = pg.k.f20365a;
        k.l(uri, "CONTENT_URI");
        Cursor cursorQuery = InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri, null, "time >= ?", strArr, "_id ASC");
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = DailyLivingAreaEvent.class.getDeclaredFields();
        Constructor constructor2 = DailyLivingAreaEvent.class.getConstructor(new Class[0]);
        if (cursorQuery != null) {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorQuery)) {
                    runestoneLogger.d("Cursor count: " + cursorQuery.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            k.l(declaredFields, "fields");
                            int length = declaredFields.length;
                            int i10 = i6;
                            while (i10 < length) {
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
                                            k.l(type, "field.type");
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
                                            ApiResult.ERROR error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                                            c.l(cursorQuery, null);
                                            return error;
                                        }
                                        try {
                                            throw th;
                                        } catch (Throwable th2) {
                                            c.l(cursorQuery, th);
                                            throw th2;
                                        }
                                    }
                                }
                                i10++;
                                i6 = 0;
                            }
                            arrayList.add(objNewInstance);
                            if (!cursorQuery.moveToNext()) {
                                break;
                            }
                            i6 = 0;
                        } catch (Exception e10) {
                            runestoneLogger.e("Uncaught exception occurred while parse cursor : " + e10);
                            e10.printStackTrace();
                            ApiResult.ERROR error2 = new ApiResult.ERROR(companion.getResultNotDefinedError());
                            c.l(cursorQuery, null);
                            return error2;
                        }
                    }
                }
                c.l(cursorQuery, null);
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return new ApiResult.SUCCESS(arrayList, companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<AltPlaceEvent, CommonCode> getLastAltPlaceEvent() {
        return new ApiResult.ERROR(CommonCode.RESULT_NOT_SUPPORTED_RUNESTONE_VERSION);
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0134  */
    /* JADX WARN: Code duplicated, block: B:53:0x0144  */
    /* JADX WARN: Code duplicated, block: B:54:0x014b  */
    /* JADX WARN: Code duplicated, block: B:55:0x0160  */
    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<CountryEvent, CommonCode> getLastCountryEvent() throws NoSuchMethodException {
        ApiResult error;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        ApiResult<CountryEvent, CommonCode> error2;
        Uri uriWithAppendedPath = Uri.withAppendedPath(i.f20363a, PlaceEventModuleKt.COUNTRY_EVENT_COMMAND_LAST);
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Cursor cursorB = w1.a.b(uriWithAppendedPath, "uri", generalQuery, uriWithAppendedPath, null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = CountryEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = CountryEvent.class.getConstructor(new Class[0]);
        if (cursorB == null) {
            error = new ApiResult.SUCCESS(arrayList, companion);
        } else {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorB)) {
                    runestoneLogger.d("Cursor count: " + cursorB.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            k.l(declaredFields, "fields");
                            int length = declaredFields.length;
                            int i10 = i6;
                            while (true) {
                                if (i6 < length) {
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
                                                k.l(type, "field.type");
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
                                                error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                                                c.l(cursorB, null);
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
                                    i6++;
                                    i10 = 0;
                                } else {
                                    arrayList.add(objNewInstance);
                                    if (cursorB.moveToNext()) {
                                        i6 = 0;
                                    }
                                }
                            }
                        } catch (Exception e10) {
                            runestoneLogger.e("Uncaught exception occurred while parse cursor : " + e10);
                            e10.printStackTrace();
                            error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                            c.l(cursorB, null);
                        }
                    }
                }
                c.l(cursorB, null);
                error = new ApiResult.SUCCESS(arrayList, companion);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorB, th2);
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

    /* JADX WARN: Code duplicated, block: B:51:0x012f  */
    /* JADX WARN: Code duplicated, block: B:53:0x013f  */
    /* JADX WARN: Code duplicated, block: B:54:0x0146  */
    /* JADX WARN: Code duplicated, block: B:55:0x015b  */
    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<DailyLivingAreaEvent, CommonCode> getLastDailyLivingAreaEvent() throws NoSuchMethodException {
        ApiResult error;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        ApiResult<DailyLivingAreaEvent, CommonCode> error2;
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = pg.k.f20365a;
        Cursor cursorB = w1.a.b(uri, "CONTENT_URI", generalQuery, uri, null, null, null, "_id DESC LIMIT 1");
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = DailyLivingAreaEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = DailyLivingAreaEvent.class.getConstructor(new Class[0]);
        if (cursorB == null) {
            error = new ApiResult.SUCCESS(arrayList, companion);
        } else {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorB)) {
                    runestoneLogger.d("Cursor count: " + cursorB.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            k.l(declaredFields, "fields");
                            int length = declaredFields.length;
                            int i10 = i6;
                            while (true) {
                                if (i6 < length) {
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
                                                k.l(type, "field.type");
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
                                                error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                                                c.l(cursorB, null);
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
                                    i6++;
                                    i10 = 0;
                                } else {
                                    arrayList.add(objNewInstance);
                                    if (cursorB.moveToNext()) {
                                        i6 = 0;
                                    }
                                }
                            }
                        } catch (Exception e10) {
                            runestoneLogger.e("Uncaught exception occurred while parse cursor : " + e10);
                            e10.printStackTrace();
                            error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                            c.l(cursorB, null);
                        }
                    }
                }
                c.l(cursorB, null);
                error = new ApiResult.SUCCESS(arrayList, companion);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorB, th2);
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

    /* JADX WARN: Code duplicated, block: B:51:0x012f  */
    /* JADX WARN: Code duplicated, block: B:53:0x013f  */
    /* JADX WARN: Code duplicated, block: B:54:0x0146  */
    /* JADX WARN: Code duplicated, block: B:55:0x015b  */
    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<CurrentPlaceEvent, CommonCode> getLastPlaceEvent() throws NoSuchMethodException {
        ApiResult error;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        ApiResult<CurrentPlaceEvent, CommonCode> error2;
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = j.f20364a;
        Cursor cursorB = w1.a.b(uri, "CONTENT_URI", generalQuery, uri, null, null, null, "_id DESC LIMIT 1");
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = CurrentPlaceEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = CurrentPlaceEvent.class.getConstructor(new Class[0]);
        if (cursorB == null) {
            error = new ApiResult.SUCCESS(arrayList, companion);
        } else {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorB)) {
                    runestoneLogger.d("Cursor count: " + cursorB.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            k.l(declaredFields, "fields");
                            int length = declaredFields.length;
                            int i10 = i6;
                            while (true) {
                                if (i6 < length) {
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
                                                k.l(type, "field.type");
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
                                                error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                                                c.l(cursorB, null);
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
                                    i6++;
                                    i10 = 0;
                                } else {
                                    arrayList.add(objNewInstance);
                                    if (cursorB.moveToNext()) {
                                        i6 = 0;
                                    }
                                }
                            }
                        } catch (Exception e10) {
                            runestoneLogger.e("Uncaught exception occurred while parse cursor : " + e10);
                            e10.printStackTrace();
                            error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                            c.l(cursorB, null);
                        }
                    }
                }
                c.l(cursorB, null);
                error = new ApiResult.SUCCESS(arrayList, companion);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorB, th2);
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

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<List<CurrentPlaceEvent>, CommonCode> getPlaceEvents(long j10) throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        int i6 = 0;
        String[] strArr = {String.valueOf(j10)};
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = j.f20364a;
        k.l(uri, "CONTENT_URI");
        Cursor cursorQuery = InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri, null, "time >= ?", strArr, "_id ASC");
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = CurrentPlaceEvent.class.getDeclaredFields();
        Constructor constructor2 = CurrentPlaceEvent.class.getConstructor(new Class[0]);
        if (cursorQuery != null) {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorQuery)) {
                    runestoneLogger.d("Cursor count: " + cursorQuery.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            k.l(declaredFields, "fields");
                            int length = declaredFields.length;
                            int i10 = i6;
                            while (i10 < length) {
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
                                            k.l(type, "field.type");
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
                                            ApiResult.ERROR error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                                            c.l(cursorQuery, null);
                                            return error;
                                        }
                                        try {
                                            throw th;
                                        } catch (Throwable th2) {
                                            c.l(cursorQuery, th);
                                            throw th2;
                                        }
                                    }
                                }
                                i10++;
                                i6 = 0;
                            }
                            arrayList.add(objNewInstance);
                            if (!cursorQuery.moveToNext()) {
                                break;
                            }
                            i6 = 0;
                        } catch (Exception e10) {
                            runestoneLogger.e("Uncaught exception occurred while parse cursor : " + e10);
                            e10.printStackTrace();
                            ApiResult.ERROR error2 = new ApiResult.ERROR(companion.getResultNotDefinedError());
                            c.l(cursorQuery, null);
                            return error2;
                        }
                    }
                }
                c.l(cursorQuery, null);
            } catch (Throwable th3) {
                throw th3;
            }
        }
        return new ApiResult.SUCCESS(arrayList, companion);
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<BroadcastReceiver, CommonCode> registerAltPlaceEventsListener(um.a aVar) {
        k.m(aVar, "onReceived");
        return new ApiResult.ERROR(CommonCode.RESULT_NOT_SUPPORTED_RUNESTONE_VERSION);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<BroadcastReceiver, CommonCode> registerCountryEventsListener(um.a aVar) {
        RunestoneBroadcastReceiver runestoneBroadcastReceiverE = w1.a.e(aVar, "onReceived", aVar);
        IntentFilter intentFilterA = w1.a.a("android.intent.action.PROVIDER_CHANGED", "content", "com.samsung.android.rubin.context.placeevent", null);
        intentFilterA.addDataPath("/country_event.*", 2);
        ((Context) getCtx().mo181invoke()).registerReceiver(runestoneBroadcastReceiverE, intentFilterA);
        return new ApiResult.SUCCESS(runestoneBroadcastReceiverE, CommonCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<BroadcastReceiver, CommonCode> registerDailyLivingAreaEventsListener(um.a aVar) {
        RunestoneBroadcastReceiver runestoneBroadcastReceiverE = w1.a.e(aVar, "onReceived", aVar);
        IntentFilter intentFilterA = w1.a.a("android.intent.action.PROVIDER_CHANGED", "content", "com.samsung.android.rubin.context.placeevent", null);
        intentFilterA.addDataPath("/daily_living_area_event.*", 2);
        ((Context) getCtx().mo181invoke()).registerReceiver(runestoneBroadcastReceiverE, intentFilterA);
        return new ApiResult.SUCCESS(runestoneBroadcastReceiverE, CommonCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<BroadcastReceiver, CommonCode> registerPlaceEventsListener(um.a aVar) {
        RunestoneBroadcastReceiver runestoneBroadcastReceiverE = w1.a.e(aVar, "onReceived", aVar);
        IntentFilter intentFilterA = w1.a.a("android.intent.action.PROVIDER_CHANGED", "content", "com.samsung.android.rubin.context.placeevent", null);
        intentFilterA.addDataPath("/current_place_event.*", 2);
        ((Context) getCtx().mo181invoke()).registerReceiver(runestoneBroadcastReceiverE, intentFilterA);
        return new ApiResult.SUCCESS(runestoneBroadcastReceiverE, CommonCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<List<AltPlaceEvent>, CommonCode> getAltPlaceEvents() {
        return new ApiResult.ERROR(CommonCode.RESULT_NOT_SUPPORTED_RUNESTONE_VERSION);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<List<CountryEvent>, CommonCode> getCountryEvents() throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = i.f20363a;
        Cursor cursorB = w1.a.b(uri, "CONTENT_URI", generalQuery, uri, null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = CountryEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = CountryEvent.class.getConstructor(new Class[0]);
        if (cursorB != null) {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorB)) {
                    runestoneLogger.d("Cursor count: " + cursorB.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            k.l(declaredFields, "fields");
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
                                            k.l(type, "field.type");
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

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<List<DailyLivingAreaEvent>, CommonCode> getDailyLivingAreaEvents() throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = pg.k.f20365a;
        Cursor cursorB = w1.a.b(uri, "CONTENT_URI", generalQuery, uri, null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = DailyLivingAreaEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = DailyLivingAreaEvent.class.getConstructor(new Class[0]);
        if (cursorB != null) {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorB)) {
                    runestoneLogger.d("Cursor count: " + cursorB.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            k.l(declaredFields, "fields");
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
                                            k.l(type, "field.type");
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

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.place.event.PlaceEventModule
    public ApiResult<List<CurrentPlaceEvent>, CommonCode> getPlaceEvents() throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = j.f20364a;
        Cursor cursorB = w1.a.b(uri, "CONTENT_URI", generalQuery, uri, null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = CurrentPlaceEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = CurrentPlaceEvent.class.getConstructor(new Class[0]);
        if (cursorB != null) {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorB)) {
                    runestoneLogger.d("Cursor count: " + cursorB.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            k.l(declaredFields, "fields");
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
                                            k.l(type, "field.type");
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
}
