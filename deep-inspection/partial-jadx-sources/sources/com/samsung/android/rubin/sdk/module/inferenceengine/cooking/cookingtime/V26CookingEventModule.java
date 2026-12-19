package com.samsung.android.rubin.sdk.module.inferenceengine.cooking.cookingtime;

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
import com.samsung.android.rubin.sdk.module.inferenceengine.cooking.model.CookingEvent;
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
@RequireRunestone(version = "2.6")
public final class V26CookingEventModule implements CookingEventModule {
    private final d ctx$delegate;
    private final d logger$delegate;
    private final List<Uri> uris;

    public V26CookingEventModule() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V26CookingEventModule$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V26CookingEventModule$special$$inlined$inject$2.INSTANCE);
        this.uris = a.O(pg.d.f20358a);
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    private final um.a getLogger() {
        return (um.a) this.logger$delegate.getValue();
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.cooking.cookingtime.CookingEventModule
    public ApiResult<List<CookingEvent>, CommonCode> getCookingEvents() {
        return getCookingEvents(0L, 0L);
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.cooking.cookingtime.CookingEventModule
    public ApiResult<BroadcastReceiver, CommonCode> registerListener(um.a aVar) {
        RunestoneBroadcastReceiver runestoneBroadcastReceiverE = w1.a.e(aVar, "onReceived", aVar);
        IntentFilter intentFilterA = w1.a.a("android.intent.action.PROVIDER_CHANGED", "content", "com.samsung.android.rubin.context.cookingevent", null);
        intentFilterA.addDataPath("/cooking_event.*", 2);
        ((Context) getCtx().mo181invoke()).registerReceiver(runestoneBroadcastReceiverE, intentFilterA);
        return new ApiResult.SUCCESS(runestoneBroadcastReceiverE, CommonCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.cooking.cookingtime.CookingEventModule
    public ApiResult<List<CookingEvent>, CommonCode> getCookingEvents(long j10, long j11) throws NoSuchMethodException {
        String str;
        String[] strArr;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        int i6 = 0;
        if (j10 == 0 || j11 == 0) {
            str = null;
            strArr = null;
        } else {
            strArr = new String[]{String.valueOf(j10), String.valueOf(j11)};
            str = "timestamp >= ? AND timestamp <= ?";
        }
        Cursor cursorQuery = InjectorKt.getContentResolver(getCtx()).query(pg.d.f20358a, null, str, strArr, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = CookingEvent.class.getDeclaredFields();
        Constructor constructor2 = CookingEvent.class.getConstructor(new Class[0]);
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
}
