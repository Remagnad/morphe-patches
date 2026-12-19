package com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.RunestoneBroadcastReceiver;
import com.samsung.android.rubin.sdk.common.RunestoneLogger;
import com.samsung.android.rubin.sdk.common.TpoCategory;
import com.samsung.android.rubin.sdk.common.TpoSubCategory;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.inferenceengine.common.GeneralQuery;
import com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext.model.TpoContextEvent;
import com.samsung.android.rubin.sdk.util.BundleExtensionFunctionKt;
import com.samsung.android.rubin.sdk.util.BundleExtensionFunctionKt$parseBundle$$inlined$inject$1;
import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;
import gi.k;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.List;
import k9.c;
import mm.d;
import mm.f;
import nm.o;
import pg.s;
import uh.a;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "2.2")
public final class V22TpoContextModule implements TpoContextModule {
    private final d ctx$delegate;
    private final d logger$delegate;
    private final List<Uri> uris;

    public V22TpoContextModule() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V22TpoContextModule$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V22TpoContextModule$special$$inlined$inject$2.INSTANCE);
        this.uris = a.P(s.f20373a, s.f20374b);
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final um.a getLogger() {
        return (um.a) this.logger$delegate.getValue();
    }

    /* JADX WARN: Code duplicated, block: B:130:0x024c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:134:0x00ed A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:141:0x0143 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:142:0x0143 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:143:0x0143 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:149:0x02a0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:150:0x02a0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:151:0x02a0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:34:0x00f3 A[Catch: IllegalArgumentException -> 0x0107, Exception -> 0x0164, all -> 0x0194, TryCatch #5 {Exception -> 0x0164, blocks: (B:18:0x00a0, B:20:0x00b0, B:22:0x00c8, B:25:0x00d0, B:27:0x00dd, B:32:0x00ed, B:34:0x00f3, B:37:0x00fd, B:39:0x0103, B:42:0x0108, B:47:0x0134, B:51:0x0151), top: B:132:0x00a0, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:36:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:39:0x0103 A[Catch: IllegalArgumentException -> 0x0107, Exception -> 0x0164, all -> 0x0194, TRY_LEAVE, TryCatch #5 {Exception -> 0x0164, blocks: (B:18:0x00a0, B:20:0x00b0, B:22:0x00c8, B:25:0x00d0, B:27:0x00dd, B:32:0x00ed, B:34:0x00f3, B:37:0x00fd, B:39:0x0103, B:42:0x0108, B:47:0x0134, B:51:0x0151), top: B:132:0x00a0, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:90:0x0252 A[Catch: IllegalArgumentException -> 0x0266, Exception -> 0x02c2, all -> 0x02f0, TryCatch #7 {Exception -> 0x02c2, blocks: (B:74:0x01fd, B:76:0x020b, B:78:0x0227, B:81:0x022f, B:83:0x023c, B:88:0x024c, B:90:0x0252, B:93:0x025c, B:95:0x0262, B:98:0x0267, B:103:0x0292, B:107:0x02b0), top: B:136:0x01fd, outer: #0 }] */
    /* JADX WARN: Code duplicated, block: B:92:0x025b  */
    /* JADX WARN: Code duplicated, block: B:95:0x0262 A[Catch: IllegalArgumentException -> 0x0266, Exception -> 0x02c2, all -> 0x02f0, TRY_LEAVE, TryCatch #7 {Exception -> 0x02c2, blocks: (B:74:0x01fd, B:76:0x020b, B:78:0x0227, B:81:0x022f, B:83:0x023c, B:88:0x024c, B:90:0x0252, B:93:0x025c, B:95:0x0262, B:98:0x0267, B:103:0x0292, B:107:0x02b0), top: B:136:0x01fd, outer: #0 }] */
    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext.TpoContextModule
    public ApiResult<List<TpoContextEvent>, CommonCode> getTpoContextHistory(TpoCategory tpoCategory, TpoSubCategory tpoSubCategory) throws NoSuchMethodException {
        String str;
        ContractMapperInterface<?, ?> contractMapperInterfaceNewInstance;
        String strKey;
        Object obj;
        Class<ContractMapper> cls;
        Field[] fieldArr;
        ContractMapperInterface<?, ?> contractMapperInterfaceNewInstance2;
        String strKey2;
        Object obj2;
        f[] fVarArr = new f[2];
        int i6 = 0;
        fVarArr[0] = new f(tpoCategory != null ? tpoCategory.toString() : null, "category");
        fVarArr[1] = new f(tpoSubCategory != null ? tpoSubCategory.toString() : null, "subcategory");
        GeneralQuery.SelectionBuilder selectionBuilder = new GeneralQuery.SelectionBuilder(a.P(fVarArr));
        Class<ContractMapper> cls2 = ContractMapper.class;
        Class<ContractKey> cls3 = ContractKey.class;
        String str2 = "fields";
        if (selectionBuilder.isEmpty()) {
            GeneralQuery generalQuery = GeneralQuery.INSTANCE;
            Uri uri = s.f20373a;
            Cursor cursorB = w1.a.b(uri, "CONTENT_URI", generalQuery, uri, null, null, null, null);
            RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
            CommonCode.Companion companion = CommonCode.Companion;
            ArrayList arrayList = new ArrayList();
            Field[] declaredFields = TpoContextEvent.class.getDeclaredFields();
            Constructor constructor = TpoContextEvent.class.getConstructor(new Class[0]);
            if (cursorB != null) {
                try {
                    if (CursorExtendFunctionsKt.isAvailable(cursorB)) {
                        runestoneLogger.d("Cursor count: " + cursorB.getCount());
                        while (true) {
                            try {
                                Object objNewInstance = constructor.newInstance(new Object[i6]);
                                k.l(declaredFields, "fields");
                                int length = declaredFields.length;
                                Constructor constructor2 = constructor;
                                int i10 = 0;
                                while (i10 < length) {
                                    int i11 = length;
                                    Field field = declaredFields[i10];
                                    field.setAccessible(true);
                                    ContractKey contractKey = (ContractKey) field.getAnnotation(cls3);
                                    ContractMapper contractMapper = (ContractMapper) field.getAnnotation(cls2);
                                    Class<? extends ContractMapperInterface<?, ?>> clsValue = contractMapper != null ? contractMapper.value() : null;
                                    if (clsValue != null) {
                                        fieldArr = declaredFields;
                                        cls = cls2;
                                        Constructor<? extends ContractMapperInterface<?, ?>> constructor3 = clsValue.getConstructor(new Class[0]);
                                        contractMapperInterfaceNewInstance2 = constructor3 != null ? constructor3.newInstance(new Object[0]) : null;
                                        if (contractKey != null) {
                                            try {
                                                strKey2 = contractKey.key();
                                                if (strKey2 != null) {
                                                    Class<?> type = field.getType();
                                                    k.l(type, "field.type");
                                                    if (contractMapperInterfaceNewInstance2 == null) {
                                                        contractMapperInterfaceNewInstance2 = null;
                                                    }
                                                    obj2 = CursorExtendFunctionsKt.get(cursorB, strKey2, type, contractMapperInterfaceNewInstance2);
                                                    if (obj2 != null) {
                                                        field.set(objNewInstance, obj2);
                                                    }
                                                }
                                            } catch (IllegalArgumentException e3) {
                                                runestoneLogger.e("Cursor parsing error -> " + e3.getMessage() + " for " + field.getName());
                                                if (contractKey.isMandatory()) {
                                                    ApiResult.ERROR error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                                                    c.l(cursorB, null);
                                                    return error;
                                                }
                                            }
                                        }
                                        i10++;
                                        declaredFields = fieldArr;
                                        cls2 = cls;
                                        length = i11;
                                    } else {
                                        cls = cls2;
                                        fieldArr = declaredFields;
                                    }
                                    if (contractKey != null) {
                                        strKey2 = contractKey.key();
                                        if (strKey2 != null) {
                                            Class<?> type2 = field.getType();
                                            k.l(type2, "field.type");
                                            if (contractMapperInterfaceNewInstance2 == null) {
                                                contractMapperInterfaceNewInstance2 = null;
                                            }
                                            obj2 = CursorExtendFunctionsKt.get(cursorB, strKey2, type2, contractMapperInterfaceNewInstance2);
                                            if (obj2 != null) {
                                                field.set(objNewInstance, obj2);
                                            }
                                        }
                                    }
                                    i10++;
                                    declaredFields = fieldArr;
                                    cls2 = cls;
                                    length = i11;
                                }
                                Class<ContractMapper> cls4 = cls2;
                                Field[] fieldArr2 = declaredFields;
                                arrayList.add(objNewInstance);
                                if (!cursorB.moveToNext()) {
                                    break;
                                }
                                i6 = 0;
                                constructor = constructor2;
                                declaredFields = fieldArr2;
                                cls2 = cls4;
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
        Class<ContractMapper> cls5 = cls2;
        GeneralQuery generalQuery2 = GeneralQuery.INSTANCE;
        Uri uri2 = s.f20373a;
        k.l(uri2, "CONTENT_URI");
        Cursor cursorQuery = InjectorKt.getContentResolver(generalQuery2.getCtx()).query(uri2, null, selectionBuilder.getSelection(), selectionBuilder.getSelectionArgs(), "_id ASC");
        RunestoneLogger runestoneLogger2 = (RunestoneLogger) generalQuery2.getLogger().mo181invoke();
        CommonCode.Companion companion2 = CommonCode.Companion;
        ArrayList arrayList2 = new ArrayList();
        Field[] declaredFields2 = TpoContextEvent.class.getDeclaredFields();
        Constructor constructor4 = TpoContextEvent.class.getConstructor(new Class[0]);
        if (cursorQuery != null) {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorQuery)) {
                    runestoneLogger2.d("Cursor count: " + cursorQuery.getCount());
                    while (true) {
                        try {
                            Object objNewInstance2 = constructor4.newInstance(new Object[0]);
                            k.l(declaredFields2, str2);
                            int length2 = declaredFields2.length;
                            int i12 = 0;
                            while (i12 < length2) {
                                Constructor constructor5 = constructor4;
                                Field field2 = declaredFields2[i12];
                                field2.setAccessible(true);
                                ContractKey contractKey2 = (ContractKey) field2.getAnnotation(cls3);
                                Class<ContractKey> cls6 = cls3;
                                Class<ContractMapper> cls7 = cls5;
                                ContractMapper contractMapper2 = (ContractMapper) field2.getAnnotation(cls7);
                                Class<? extends ContractMapperInterface<?, ?>> clsValue2 = contractMapper2 != null ? contractMapper2.value() : null;
                                if (clsValue2 != null) {
                                    cls5 = cls7;
                                    str = str2;
                                    Constructor<? extends ContractMapperInterface<?, ?>> constructor6 = clsValue2.getConstructor(new Class[0]);
                                    contractMapperInterfaceNewInstance = constructor6 != null ? constructor6.newInstance(new Object[0]) : null;
                                    if (contractKey2 != null) {
                                        try {
                                            strKey = contractKey2.key();
                                            if (strKey != null) {
                                                Class<?> type3 = field2.getType();
                                                k.l(type3, "field.type");
                                                if (contractMapperInterfaceNewInstance == null) {
                                                    contractMapperInterfaceNewInstance = null;
                                                }
                                                obj = CursorExtendFunctionsKt.get(cursorQuery, strKey, type3, contractMapperInterfaceNewInstance);
                                                if (obj != null) {
                                                    field2.set(objNewInstance2, obj);
                                                }
                                            }
                                        } catch (IllegalArgumentException e11) {
                                            runestoneLogger2.e("Cursor parsing error -> " + e11.getMessage() + " for " + field2.getName());
                                            boolean z2 = true;
                                            if (!contractKey2.isMandatory()) {
                                                z2 = false;
                                            }
                                            if (z2) {
                                                ApiResult.ERROR error3 = new ApiResult.ERROR(companion2.getResultNotDefinedError());
                                                c.l(cursorQuery, null);
                                                return error3;
                                            }
                                        }
                                    }
                                    i12++;
                                    constructor4 = constructor5;
                                    cls3 = cls6;
                                    str2 = str;
                                } else {
                                    cls5 = cls7;
                                    str = str2;
                                }
                                if (contractKey2 != null) {
                                    strKey = contractKey2.key();
                                    if (strKey != null) {
                                        Class<?> type4 = field2.getType();
                                        k.l(type4, "field.type");
                                        if (contractMapperInterfaceNewInstance == null) {
                                            contractMapperInterfaceNewInstance = null;
                                        }
                                        obj = CursorExtendFunctionsKt.get(cursorQuery, strKey, type4, contractMapperInterfaceNewInstance);
                                        if (obj != null) {
                                            field2.set(objNewInstance2, obj);
                                        }
                                    }
                                }
                                i12++;
                                constructor4 = constructor5;
                                cls3 = cls6;
                                str2 = str;
                            }
                            Constructor constructor7 = constructor4;
                            Class<ContractKey> cls8 = cls3;
                            String str3 = str2;
                            arrayList2.add(objNewInstance2);
                            if (!cursorQuery.moveToNext()) {
                                break;
                            }
                            constructor4 = constructor7;
                            cls3 = cls8;
                            str2 = str3;
                        } catch (Exception e12) {
                            runestoneLogger2.e("Uncaught exception occurred while parse cursor : " + e12);
                            e12.printStackTrace();
                            ApiResult.ERROR error4 = new ApiResult.ERROR(companion2.getResultNotDefinedError());
                            c.l(cursorQuery, null);
                            return error4;
                        }
                    }
                }
                c.l(cursorQuery, null);
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    c.l(cursorQuery, th4);
                    throw th5;
                }
            }
        }
        return new ApiResult.SUCCESS(arrayList2, companion2);
    }

    /* JADX WARN: Code duplicated, block: B:130:0x024c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:134:0x00ed A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:141:0x0143 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:142:0x0143 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:143:0x0143 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:149:0x02a0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:150:0x02a0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:151:0x02a0 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:34:0x00f3 A[Catch: IllegalArgumentException -> 0x0107, Exception -> 0x0164, all -> 0x0194, TryCatch #5 {Exception -> 0x0164, blocks: (B:18:0x00a0, B:20:0x00b0, B:22:0x00c8, B:25:0x00d0, B:27:0x00dd, B:32:0x00ed, B:34:0x00f3, B:37:0x00fd, B:39:0x0103, B:42:0x0108, B:47:0x0134, B:51:0x0151), top: B:132:0x00a0, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:36:0x00fc  */
    /* JADX WARN: Code duplicated, block: B:39:0x0103 A[Catch: IllegalArgumentException -> 0x0107, Exception -> 0x0164, all -> 0x0194, TRY_LEAVE, TryCatch #5 {Exception -> 0x0164, blocks: (B:18:0x00a0, B:20:0x00b0, B:22:0x00c8, B:25:0x00d0, B:27:0x00dd, B:32:0x00ed, B:34:0x00f3, B:37:0x00fd, B:39:0x0103, B:42:0x0108, B:47:0x0134, B:51:0x0151), top: B:132:0x00a0, outer: #2 }] */
    /* JADX WARN: Code duplicated, block: B:90:0x0252 A[Catch: IllegalArgumentException -> 0x0266, Exception -> 0x02c2, all -> 0x02f0, TryCatch #7 {Exception -> 0x02c2, blocks: (B:74:0x01fd, B:76:0x020b, B:78:0x0227, B:81:0x022f, B:83:0x023c, B:88:0x024c, B:90:0x0252, B:93:0x025c, B:95:0x0262, B:98:0x0267, B:103:0x0292, B:107:0x02b0), top: B:136:0x01fd, outer: #0 }] */
    /* JADX WARN: Code duplicated, block: B:92:0x025b  */
    /* JADX WARN: Code duplicated, block: B:95:0x0262 A[Catch: IllegalArgumentException -> 0x0266, Exception -> 0x02c2, all -> 0x02f0, TRY_LEAVE, TryCatch #7 {Exception -> 0x02c2, blocks: (B:74:0x01fd, B:76:0x020b, B:78:0x0227, B:81:0x022f, B:83:0x023c, B:88:0x024c, B:90:0x0252, B:93:0x025c, B:95:0x0262, B:98:0x0267, B:103:0x0292, B:107:0x02b0), top: B:136:0x01fd, outer: #0 }] */
    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext.TpoContextModule
    public ApiResult<List<TpoContextEvent>, CommonCode> getTpoContextSnapshots(TpoCategory tpoCategory, TpoSubCategory tpoSubCategory) throws NoSuchMethodException {
        String str;
        ContractMapperInterface<?, ?> contractMapperInterfaceNewInstance;
        String strKey;
        Object obj;
        Class<ContractMapper> cls;
        Field[] fieldArr;
        ContractMapperInterface<?, ?> contractMapperInterfaceNewInstance2;
        String strKey2;
        Object obj2;
        f[] fVarArr = new f[2];
        int i6 = 0;
        fVarArr[0] = new f(tpoCategory != null ? tpoCategory.toString() : null, "category");
        fVarArr[1] = new f(tpoSubCategory != null ? tpoSubCategory.toString() : null, "subcategory");
        GeneralQuery.SelectionBuilder selectionBuilder = new GeneralQuery.SelectionBuilder(a.P(fVarArr));
        Class<ContractMapper> cls2 = ContractMapper.class;
        Class<ContractKey> cls3 = ContractKey.class;
        String str2 = "fields";
        if (selectionBuilder.isEmpty()) {
            GeneralQuery generalQuery = GeneralQuery.INSTANCE;
            Uri uri = s.f20374b;
            Cursor cursorB = w1.a.b(uri, "CONTENT_SNAPSHOT_URI", generalQuery, uri, null, null, null, null);
            RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
            CommonCode.Companion companion = CommonCode.Companion;
            ArrayList arrayList = new ArrayList();
            Field[] declaredFields = TpoContextEvent.class.getDeclaredFields();
            Constructor constructor = TpoContextEvent.class.getConstructor(new Class[0]);
            if (cursorB != null) {
                try {
                    if (CursorExtendFunctionsKt.isAvailable(cursorB)) {
                        runestoneLogger.d("Cursor count: " + cursorB.getCount());
                        while (true) {
                            try {
                                Object objNewInstance = constructor.newInstance(new Object[i6]);
                                k.l(declaredFields, "fields");
                                int length = declaredFields.length;
                                Constructor constructor2 = constructor;
                                int i10 = 0;
                                while (i10 < length) {
                                    int i11 = length;
                                    Field field = declaredFields[i10];
                                    field.setAccessible(true);
                                    ContractKey contractKey = (ContractKey) field.getAnnotation(cls3);
                                    ContractMapper contractMapper = (ContractMapper) field.getAnnotation(cls2);
                                    Class<? extends ContractMapperInterface<?, ?>> clsValue = contractMapper != null ? contractMapper.value() : null;
                                    if (clsValue != null) {
                                        fieldArr = declaredFields;
                                        cls = cls2;
                                        Constructor<? extends ContractMapperInterface<?, ?>> constructor3 = clsValue.getConstructor(new Class[0]);
                                        contractMapperInterfaceNewInstance2 = constructor3 != null ? constructor3.newInstance(new Object[0]) : null;
                                        if (contractKey != null) {
                                            try {
                                                strKey2 = contractKey.key();
                                                if (strKey2 != null) {
                                                    Class<?> type = field.getType();
                                                    k.l(type, "field.type");
                                                    if (contractMapperInterfaceNewInstance2 == null) {
                                                        contractMapperInterfaceNewInstance2 = null;
                                                    }
                                                    obj2 = CursorExtendFunctionsKt.get(cursorB, strKey2, type, contractMapperInterfaceNewInstance2);
                                                    if (obj2 != null) {
                                                        field.set(objNewInstance, obj2);
                                                    }
                                                }
                                            } catch (IllegalArgumentException e3) {
                                                runestoneLogger.e("Cursor parsing error -> " + e3.getMessage() + " for " + field.getName());
                                                if (contractKey.isMandatory()) {
                                                    ApiResult.ERROR error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                                                    c.l(cursorB, null);
                                                    return error;
                                                }
                                            }
                                        }
                                        i10++;
                                        declaredFields = fieldArr;
                                        cls2 = cls;
                                        length = i11;
                                    } else {
                                        cls = cls2;
                                        fieldArr = declaredFields;
                                    }
                                    if (contractKey != null) {
                                        strKey2 = contractKey.key();
                                        if (strKey2 != null) {
                                            Class<?> type2 = field.getType();
                                            k.l(type2, "field.type");
                                            if (contractMapperInterfaceNewInstance2 == null) {
                                                contractMapperInterfaceNewInstance2 = null;
                                            }
                                            obj2 = CursorExtendFunctionsKt.get(cursorB, strKey2, type2, contractMapperInterfaceNewInstance2);
                                            if (obj2 != null) {
                                                field.set(objNewInstance, obj2);
                                            }
                                        }
                                    }
                                    i10++;
                                    declaredFields = fieldArr;
                                    cls2 = cls;
                                    length = i11;
                                }
                                Class<ContractMapper> cls4 = cls2;
                                Field[] fieldArr2 = declaredFields;
                                arrayList.add(objNewInstance);
                                if (!cursorB.moveToNext()) {
                                    break;
                                }
                                i6 = 0;
                                constructor = constructor2;
                                declaredFields = fieldArr2;
                                cls2 = cls4;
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
        Class<ContractMapper> cls5 = cls2;
        GeneralQuery generalQuery2 = GeneralQuery.INSTANCE;
        Uri uri2 = s.f20374b;
        k.l(uri2, "CONTENT_SNAPSHOT_URI");
        Cursor cursorQuery = InjectorKt.getContentResolver(generalQuery2.getCtx()).query(uri2, null, selectionBuilder.getSelection(), selectionBuilder.getSelectionArgs(), "_id ASC");
        RunestoneLogger runestoneLogger2 = (RunestoneLogger) generalQuery2.getLogger().mo181invoke();
        CommonCode.Companion companion2 = CommonCode.Companion;
        ArrayList arrayList2 = new ArrayList();
        Field[] declaredFields2 = TpoContextEvent.class.getDeclaredFields();
        Constructor constructor4 = TpoContextEvent.class.getConstructor(new Class[0]);
        if (cursorQuery != null) {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorQuery)) {
                    runestoneLogger2.d("Cursor count: " + cursorQuery.getCount());
                    while (true) {
                        try {
                            Object objNewInstance2 = constructor4.newInstance(new Object[0]);
                            k.l(declaredFields2, str2);
                            int length2 = declaredFields2.length;
                            int i12 = 0;
                            while (i12 < length2) {
                                Constructor constructor5 = constructor4;
                                Field field2 = declaredFields2[i12];
                                field2.setAccessible(true);
                                ContractKey contractKey2 = (ContractKey) field2.getAnnotation(cls3);
                                Class<ContractKey> cls6 = cls3;
                                Class<ContractMapper> cls7 = cls5;
                                ContractMapper contractMapper2 = (ContractMapper) field2.getAnnotation(cls7);
                                Class<? extends ContractMapperInterface<?, ?>> clsValue2 = contractMapper2 != null ? contractMapper2.value() : null;
                                if (clsValue2 != null) {
                                    cls5 = cls7;
                                    str = str2;
                                    Constructor<? extends ContractMapperInterface<?, ?>> constructor6 = clsValue2.getConstructor(new Class[0]);
                                    contractMapperInterfaceNewInstance = constructor6 != null ? constructor6.newInstance(new Object[0]) : null;
                                    if (contractKey2 != null) {
                                        try {
                                            strKey = contractKey2.key();
                                            if (strKey != null) {
                                                Class<?> type3 = field2.getType();
                                                k.l(type3, "field.type");
                                                if (contractMapperInterfaceNewInstance == null) {
                                                    contractMapperInterfaceNewInstance = null;
                                                }
                                                obj = CursorExtendFunctionsKt.get(cursorQuery, strKey, type3, contractMapperInterfaceNewInstance);
                                                if (obj != null) {
                                                    field2.set(objNewInstance2, obj);
                                                }
                                            }
                                        } catch (IllegalArgumentException e11) {
                                            runestoneLogger2.e("Cursor parsing error -> " + e11.getMessage() + " for " + field2.getName());
                                            boolean z2 = true;
                                            if (!contractKey2.isMandatory()) {
                                                z2 = false;
                                            }
                                            if (z2) {
                                                ApiResult.ERROR error3 = new ApiResult.ERROR(companion2.getResultNotDefinedError());
                                                c.l(cursorQuery, null);
                                                return error3;
                                            }
                                        }
                                    }
                                    i12++;
                                    constructor4 = constructor5;
                                    cls3 = cls6;
                                    str2 = str;
                                } else {
                                    cls5 = cls7;
                                    str = str2;
                                }
                                if (contractKey2 != null) {
                                    strKey = contractKey2.key();
                                    if (strKey != null) {
                                        Class<?> type4 = field2.getType();
                                        k.l(type4, "field.type");
                                        if (contractMapperInterfaceNewInstance == null) {
                                            contractMapperInterfaceNewInstance = null;
                                        }
                                        obj = CursorExtendFunctionsKt.get(cursorQuery, strKey, type4, contractMapperInterfaceNewInstance);
                                        if (obj != null) {
                                            field2.set(objNewInstance2, obj);
                                        }
                                    }
                                }
                                i12++;
                                constructor4 = constructor5;
                                cls3 = cls6;
                                str2 = str;
                            }
                            Constructor constructor7 = constructor4;
                            Class<ContractKey> cls8 = cls3;
                            String str3 = str2;
                            arrayList2.add(objNewInstance2);
                            if (!cursorQuery.moveToNext()) {
                                break;
                            }
                            constructor4 = constructor7;
                            cls3 = cls8;
                            str2 = str3;
                        } catch (Exception e12) {
                            runestoneLogger2.e("Uncaught exception occurred while parse cursor : " + e12);
                            e12.printStackTrace();
                            ApiResult.ERROR error4 = new ApiResult.ERROR(companion2.getResultNotDefinedError());
                            c.l(cursorQuery, null);
                            return error4;
                        }
                    }
                }
                c.l(cursorQuery, null);
            } catch (Throwable th4) {
                try {
                    throw th4;
                } catch (Throwable th5) {
                    c.l(cursorQuery, th4);
                    throw th5;
                }
            }
        }
        return new ApiResult.SUCCESS(arrayList2, companion2);
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    /* JADX WARN: Code duplicated, block: B:46:0x00d6 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:48:0x0017 A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0, types: [nm.o] */
    /* JADX WARN: Type inference failed for: r2v2, types: [java.util.ArrayList] */
    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext.TpoContextModule
    public ApiResult<List<TpoContextEvent>, CommonCode> parseTpoSnapshot(Intent intent) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        Object arrayList;
        TpoContextEvent tpoContextEvent;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        ArrayList<Bundle> parcelableArrayListExtra = intent != null ? intent.getParcelableArrayListExtra("tpo_snapshot") : null;
        if (parcelableArrayListExtra != null) {
            arrayList = new ArrayList();
            for (Bundle bundle : parcelableArrayListExtra) {
                k.l(bundle, "it");
                RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
                d dVarF = k.F(BundleExtensionFunctionKt$parseBundle$$inlined$inject$1.INSTANCE);
                Field[] declaredFields = TpoContextEvent.class.getDeclaredFields();
                Object objNewInstance = TpoContextEvent.class.getConstructor(new Class[0]).newInstance(new Object[0]);
                k.l(declaredFields, "fields");
                for (Field field : declaredFields) {
                    field.setAccessible(true);
                    ContractKey contractKey = (ContractKey) field.getAnnotation(ContractKey.class);
                    ContractMapper contractMapper = (ContractMapper) field.getAnnotation(ContractMapper.class);
                    Class<? extends ContractMapperInterface<?, ?>> clsValue = contractMapper != null ? contractMapper.value() : null;
                    ContractMapperInterface<?, ?> contractMapperInterfaceNewInstance = (clsValue == null || (constructor = clsValue.getConstructor(new Class[0])) == null) ? null : constructor.newInstance(new Object[0]);
                    if (contractKey != null) {
                        try {
                            String strKey = contractKey.key();
                            if (strKey != null) {
                                Class<?> type = field.getType();
                                k.l(type, "field.type");
                                if (contractMapperInterfaceNewInstance == null) {
                                    contractMapperInterfaceNewInstance = null;
                                }
                                field.set(objNewInstance, BundleExtensionFunctionKt.get(bundle, strKey, type, field, contractMapperInterfaceNewInstance));
                            }
                        } catch (IllegalArgumentException e3) {
                            InjectorKt.e(BundleExtensionFunctionKt.m183parseBundle$lambda0(dVarF), "Bundle parsing error -> " + e3.getMessage() + " for " + field.getName());
                            if (contractKey.isMandatory()) {
                                objNewInstance = null;
                                tpoContextEvent = (TpoContextEvent) objNewInstance;
                                if (tpoContextEvent != null) {
                                    arrayList.add(tpoContextEvent);
                                }
                            }
                        }
                    }
                }
                tpoContextEvent = (TpoContextEvent) objNewInstance;
                if (tpoContextEvent != null) {
                    arrayList.add(tpoContextEvent);
                }
            }
        } else {
            arrayList = o.f18313e;
        }
        return new ApiResult.SUCCESS(arrayList, CommonCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext.TpoContextModule
    public ApiResult<BroadcastReceiver, CommonCode> registerListener(e eVar) {
        k.m(eVar, "onListen");
        RunestoneBroadcastReceiver runestoneBroadcastReceiver = new RunestoneBroadcastReceiver(new V22TpoContextModule$registerListener$listener$1(this, eVar));
        ((Context) getCtx().mo181invoke()).registerReceiver(runestoneBroadcastReceiver, w1.a.a("android.intent.action.PROVIDER_CHANGED", "content", "com.samsung.android.rubin.context.tpocontext", null));
        return new ApiResult.SUCCESS(runestoneBroadcastReceiver, CommonCode.Companion);
    }
}
