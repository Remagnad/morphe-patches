package com.samsung.android.rubin.sdk.module.inferenceengine.sleep.sleeppattern;

import android.database.Cursor;
import android.net.Uri;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.RunestoneLogger;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.inferenceengine.sleep.model.SleepPattern;
import com.samsung.android.rubin.sdk.module.inferenceengine.sleep.model.SleepTimeStats;
import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;
import gi.k;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;
import k9.c;
import mm.d;
import rg.j0;
import rg.k0;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "1.5")
public final class V15SleepPatternModule implements SleepPatternModule {
    private final d ctx$delegate;
    private final d logger$delegate;
    private final List<Uri> uris;

    public V15SleepPatternModule() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V15SleepPatternModule$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V15SleepPatternModule$special$$inlined$inject$2.INSTANCE);
        this.uris = a.P(k0.f21718a, j0.f21716a);
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    private final um.a getLogger() {
        return (um.a) this.logger$delegate.getValue();
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.sleep.sleeppattern.SleepPatternModule
    public ApiResult<List<SleepPattern>, CommonCode> getSleepPatterns() throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        Cursor cursorQuery = InjectorKt.getContentResolver(getCtx()).query(j0.f21716a, null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = SleepPattern.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = SleepPattern.class.getConstructor(new Class[0]);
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

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.sleep.sleeppattern.SleepPatternModule
    public ApiResult<List<SleepTimeStats>, CommonCode> getSleepTimeStats() throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        Cursor cursorQuery = InjectorKt.getContentResolver(getCtx()).query(k0.f21718a, null, null, null, "start_time");
        RunestoneLogger runestoneLogger = (RunestoneLogger) getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = SleepTimeStats.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = SleepTimeStats.class.getConstructor(new Class[0]);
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
}
