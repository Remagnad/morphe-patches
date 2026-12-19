package com.samsung.android.rubin.sdk.module.inferenceengine.calendar.calendarevent;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.RunestoneLogger;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.inferenceengine.calendar.model.AmPm;
import com.samsung.android.rubin.sdk.module.inferenceengine.calendar.model.AmPmKt;
import com.samsung.android.rubin.sdk.module.inferenceengine.calendar.model.CalendarCategory;
import com.samsung.android.rubin.sdk.module.inferenceengine.calendar.model.CalendarCategoryMapper;
import com.samsung.android.rubin.sdk.module.inferenceengine.calendar.model.CalendarEvent;
import com.samsung.android.rubin.sdk.module.inferenceengine.common.GeneralQuery;
import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;
import gi.k;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;
import k9.c;
import mm.d;
import rg.b;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "1.5")
public final class V15CalendarEventModule implements CalendarEventModule {
    private final d ctx$delegate;
    private final List<Uri> uris;

    public V15CalendarEventModule() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V15CalendarEventModule$special$$inlined$inject$1.INSTANCE);
        this.uris = a.O(rg.a.f21677a);
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.calendar.calendarevent.CalendarEventModule
    public ApiResult<AmPm, CommonCode> getAmPm(String str, int i6) {
        k.m(str, "title");
        b bVarR = zn.a.r(i6, -1, (Context) getCtx().mo181invoke(), str);
        k.l(bVarR, "getAmPm(ctx(), title, hour)");
        return new ApiResult.SUCCESS(AmPmKt.toSdkAmPm(bVarR), CommonCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.calendar.calendarevent.CalendarEventModule
    public ApiResult<List<CalendarEvent>, CommonCode> getCalendarEvents() throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = rg.a.f21677a;
        Cursor cursorB = w1.a.b(uri, "CONTENT_URI", generalQuery, uri, null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = CalendarEvent.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = CalendarEvent.class.getConstructor(new Class[0]);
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

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.calendar.calendarevent.CalendarEventModule
    public ApiResult<CalendarCategory, CommonCode> getCategory(String str) {
        String string;
        k.m(str, "title");
        Context context = (Context) getCtx().mo181invoke();
        String string2 = null;
        if (!str.isEmpty()) {
            Bundle bundle = new Bundle();
            bundle.putString("title", str);
            Bundle bundleCall = context.getContentResolver().call(rg.c.f21685a, "get_category", (String) null, bundle);
            if (bundleCall != null && (string = bundleCall.getString("output_category")) != null && !string.equals("error")) {
                string2 = string;
            }
        }
        if (string2 == null) {
            string2 = CalendarCategory.NONE.toString();
        }
        return new ApiResult.SUCCESS(new CalendarCategoryMapper().map(string2), CommonCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.calendar.calendarevent.CalendarEventModule
    public ApiResult<AmPm, CommonCode> getAmPm(String str, int i6, int i10) {
        k.m(str, "title");
        b bVarR = zn.a.r(i6, i10, (Context) getCtx().mo181invoke(), str);
        k.l(bVarR, "getAmPm(ctx(), title, hour, dayOfWeek)");
        return new ApiResult.SUCCESS(AmPmKt.toSdkAmPm(bVarR), CommonCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.calendar.calendarevent.CalendarEventModule
    public ApiResult<List<CalendarEvent>, CommonCode> getCalendarEvents(long j10, long j11) throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        int i6 = 0;
        String[] strArr = {String.valueOf(j10), String.valueOf(j11)};
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uri = rg.a.f21677a;
        k.l(uri, "CONTENT_URI");
        Cursor cursorQuery = InjectorKt.getContentResolver(generalQuery.getCtx()).query(uri, null, "starttime >= ? AND endtime <= ?", strArr, "_id ASC");
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = CalendarEvent.class.getDeclaredFields();
        Constructor constructor2 = CalendarEvent.class.getConstructor(new Class[0]);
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
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    c.l(cursorQuery, th2);
                    throw th3;
                }
            }
        }
        return new ApiResult.SUCCESS(arrayList, companion);
    }
}
