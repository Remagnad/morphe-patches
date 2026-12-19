package com.samsung.android.rubin.sdk.module.inferenceengine.smombie.event;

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
import com.samsung.android.rubin.sdk.module.inferenceengine.smombie.model.SmombieEvent;
import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;
import gi.k;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;
import k9.c;
import mm.d;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.4")
public final class V34SmombieEventModule implements SmombieEventModule {
    private final d ctx$delegate;
    private final List<Uri> uris;

    public V34SmombieEventModule() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V34SmombieEventModule$special$$inlined$inject$1.INSTANCE);
        this.uris = a.O(zg.a.f26388a);
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.smombie.event.SmombieEventModule
    public ApiResult<List<SmombieEvent>, CommonCode> readAllSmombieEvents() throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = zg.a.f26388a;
        Cursor cursorB = w1.a.b(uri, "CONTENT_URI", generalQuery, uri, null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = SmombieEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = SmombieEvent.class.getConstructor(new Class[0]);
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

    /* JADX WARN: Code duplicated, block: B:51:0x012f  */
    /* JADX WARN: Code duplicated, block: B:53:0x013f  */
    /* JADX WARN: Code duplicated, block: B:54:0x0146  */
    /* JADX WARN: Code duplicated, block: B:55:0x015b  */
    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.smombie.event.SmombieEventModule
    public ApiResult<SmombieEvent, CommonCode> readLastSmombieEvent() throws NoSuchMethodException {
        ApiResult error;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        ApiResult<SmombieEvent, CommonCode> error2;
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = zg.a.f26388a;
        Cursor cursorB = w1.a.b(uri, "CONTENT_URI", generalQuery, uri, null, null, null, "timestamp DESC LIMIT 1");
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = SmombieEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = SmombieEvent.class.getConstructor(new Class[0]);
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

    /* JADX WARN: Code duplicated, block: B:51:0x013f  */
    /* JADX WARN: Code duplicated, block: B:53:0x014f  */
    /* JADX WARN: Code duplicated, block: B:54:0x0156  */
    /* JADX WARN: Code duplicated, block: B:55:0x016b  */
    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.smombie.event.SmombieEventModule
    public ApiResult<SmombieEvent, CommonCode> readLastSmombieEventForTpoContextEvent() throws NoSuchMethodException {
        ApiResult error;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        ApiResult<SmombieEvent, CommonCode> error2;
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = zg.a.f26388a;
        k.l(uri, "CONTENT_URI");
        Cursor cursorQuery = InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri, null, "activity_type = ? ", new String[]{"SMOMBIE"}, "timestamp DESC");
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = SmombieEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = SmombieEvent.class.getConstructor(new Class[0]);
        if (cursorQuery == null) {
            error = new ApiResult.SUCCESS(arrayList, companion);
        } else {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorQuery)) {
                    runestoneLogger.d("Cursor count: " + cursorQuery.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            k.l(declaredFields, "fields");
                            int length = declaredFields.length;
                            int i10 = i6;
                            while (true) {
                                if (i10 < length) {
                                    Field field = declaredFields[i10];
                                    boolean z2 = true;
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
                                            if (!contractKey.isMandatory()) {
                                                z2 = false;
                                            }
                                            if (z2) {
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

    /* JADX WARN: Code duplicated, block: B:51:0x0141  */
    /* JADX WARN: Code duplicated, block: B:53:0x0151  */
    /* JADX WARN: Code duplicated, block: B:54:0x0158  */
    /* JADX WARN: Code duplicated, block: B:55:0x016d  */
    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.smombie.event.SmombieEventModule
    public ApiResult<SmombieEvent, CommonCode> readLastWalkingEventForTpoContextEvent() throws NoSuchMethodException {
        ApiResult error;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        ApiResult<SmombieEvent, CommonCode> error2;
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = zg.a.f26388a;
        k.l(uri, "CONTENT_URI");
        Cursor cursorQuery = InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri, null, "activity_type = ? OR activity_type = ?", new String[]{"WALKING", "FINISH_WALKING"}, "timestamp DESC");
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = SmombieEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = SmombieEvent.class.getConstructor(new Class[0]);
        if (cursorQuery == null) {
            error = new ApiResult.SUCCESS(arrayList, companion);
        } else {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorQuery)) {
                    runestoneLogger.d("Cursor count: " + cursorQuery.getCount());
                    while (true) {
                        try {
                            Object objNewInstance = constructor2.newInstance(new Object[i6]);
                            k.l(declaredFields, "fields");
                            int length = declaredFields.length;
                            int i10 = i6;
                            while (true) {
                                if (i10 < length) {
                                    Field field = declaredFields[i10];
                                    boolean z2 = true;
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
                                            if (!contractKey.isMandatory()) {
                                                z2 = false;
                                            }
                                            if (z2) {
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

    /* JADX WARN: Code duplicated, block: B:51:0x0131  */
    /* JADX WARN: Code duplicated, block: B:53:0x0141  */
    /* JADX WARN: Code duplicated, block: B:54:0x0148  */
    /* JADX WARN: Code duplicated, block: B:55:0x015d  */
    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.smombie.event.SmombieEventModule
    public ApiResult<SmombieEvent, CommonCode> readSmombieEvent(long j10) throws NoSuchMethodException {
        ApiResult error;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        ApiResult<SmombieEvent, CommonCode> error2;
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Cursor cursorC = w1.a.c(generalQuery, w1.a.d(j10, zg.a.f26388a, "withAppendedPath(Smombie…NTENT_URI, id.toString())"), null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = SmombieEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = SmombieEvent.class.getConstructor(new Class[0]);
        if (cursorC == null) {
            error = new ApiResult.SUCCESS(arrayList, companion);
        } else {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorC)) {
                    runestoneLogger.d("Cursor count: " + cursorC.getCount());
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
                                                Object obj = CursorExtendFunctionsKt.get(cursorC, strKey, type, contractMapperInterfaceNewInstance);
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
                                                c.l(cursorC, null);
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
                                    if (cursorC.moveToNext()) {
                                        i6 = 0;
                                    }
                                }
                            }
                        } catch (Exception e10) {
                            runestoneLogger.e("Uncaught exception occurred while parse cursor : " + e10);
                            e10.printStackTrace();
                            error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                            c.l(cursorC, null);
                        }
                    }
                }
                c.l(cursorC, null);
                error = new ApiResult.SUCCESS(arrayList, companion);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorC, th2);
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

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.smombie.event.SmombieEventModule
    public ApiResult<List<SmombieEvent>, CommonCode> readSmombieEventListByTime(String str) throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        k.m(str, "timeRange");
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uriWithAppendedPath = Uri.withAppendedPath(zg.a.f26388a, str);
        Cursor cursorB = w1.a.b(uriWithAppendedPath, "withAppendedPath(Smombie…t.CONTENT_URI, timeRange)", generalQuery, uriWithAppendedPath, null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = SmombieEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = SmombieEvent.class.getConstructor(new Class[0]);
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
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorB, th2);
                    throw th3;
                }
            }
        }
        return new ApiResult.SUCCESS(arrayList, companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.smombie.event.SmombieEventModule
    public ApiResult<BroadcastReceiver, CommonCode> registerListener(um.a aVar) {
        RunestoneBroadcastReceiver runestoneBroadcastReceiverE = w1.a.e(aVar, "onReceived", aVar);
        IntentFilter intentFilterA = w1.a.a("android.intent.action.PROVIDER_CHANGED", "content", "com.samsung.android.rubin.context.smombie", null);
        intentFilterA.addDataPath("/smombie_event.*", 2);
        ((Context) getCtx().mo181invoke()).registerReceiver(runestoneBroadcastReceiverE, intentFilterA);
        return new ApiResult.SUCCESS(runestoneBroadcastReceiverE, CommonCode.Companion);
    }
}
