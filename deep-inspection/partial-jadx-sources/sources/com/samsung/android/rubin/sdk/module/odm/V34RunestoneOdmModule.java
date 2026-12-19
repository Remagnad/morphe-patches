package com.samsung.android.rubin.sdk.module.odm;

import an.f;
import android.database.Cursor;
import android.net.Uri;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.RunestoneLogger;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.module.inferenceengine.common.GeneralQuery;
import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import kotlin.jvm.internal.k;
import uh.a;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.4")
public final class V34RunestoneOdmModule implements RunestoneOdmModule {
    private final List<Uri> uris = a.O(OdmProviderContract.Companion.getAUTHORITY_URI());

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.module.odm.V34RunestoneOdmModule$getLatestOdmResult$1, reason: invalid class name */
    public static final class AnonymousClass1 extends k implements c {
        public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

        public AnonymousClass1() {
            super(1);
        }

        @Override // um.c
        public final List<RunestoneOdmResult> invoke(List<RunestoneOdmResult> list) {
            gi.k.m(list, "odmResultList");
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                long analyzedTimestamp = ((RunestoneOdmResult) obj).getAnalyzedTimestamp();
                Iterator<T> it = list.iterator();
                if (!it.hasNext()) {
                    throw new NoSuchElementException();
                }
                long analyzedTimestamp2 = ((RunestoneOdmResult) it.next()).getAnalyzedTimestamp();
                while (it.hasNext()) {
                    long analyzedTimestamp3 = ((RunestoneOdmResult) it.next()).getAnalyzedTimestamp();
                    if (analyzedTimestamp2 < analyzedTimestamp3) {
                        analyzedTimestamp2 = analyzedTimestamp3;
                    }
                }
                if (analyzedTimestamp == analyzedTimestamp2) {
                    arrayList.add(obj);
                }
            }
            return arrayList;
        }
    }

    /* JADX INFO: renamed from: com.samsung.android.rubin.sdk.module.odm.V34RunestoneOdmModule$getOdmResult$1, reason: invalid class name and case insensitive filesystem */
    public static final class C03331 extends k implements c {
        final /* synthetic */ long $endTimeStamp;
        final /* synthetic */ long $startTimestamp;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C03331(long j10, long j11) {
            super(1);
            this.$startTimestamp = j10;
            this.$endTimeStamp = j11;
        }

        @Override // um.c
        public final List<RunestoneOdmResult> invoke(List<RunestoneOdmResult> list) {
            gi.k.m(list, "odmResultList");
            long j10 = this.$startTimestamp;
            long j11 = this.$endTimeStamp;
            ArrayList arrayList = new ArrayList();
            for (Object obj : list) {
                if (new f(j10, j11).s(((RunestoneOdmResult) obj).getAnalyzedTimestamp())) {
                    arrayList.add(obj);
                }
            }
            return arrayList;
        }
    }

    @Override // com.samsung.android.rubin.sdk.module.odm.RunestoneOdmModule
    public ApiResult<List<RunestoneOdmResult>, CommonCode> getLatestOdmResult(String str) throws NoSuchMethodException {
        ApiResult error;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        gi.k.m(str, "key");
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uriBuild = OdmProviderContract.Companion.getAUTHORITY_URI().buildUpon().appendPath("result").appendPath(str).build();
        gi.k.l(uriBuild, "OdmProviderContract.AUTH…\n                .build()");
        Cursor cursorC = w1.a.c(generalQuery, uriBuild, null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = RunestoneOdmResult.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = RunestoneOdmResult.class.getConstructor(new Class[0]);
        if (cursorC == null) {
            error = new ApiResult.SUCCESS(arrayList, companion);
        } else {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorC)) {
                    runestoneLogger.d("Cursor count: " + cursorC.getCount());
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
                                            k9.c.l(cursorC, null);
                                        }
                                        return error.transform$sdk_release(AnonymousClass1.INSTANCE);
                                    }
                                }
                                i6++;
                                i10 = 0;
                            }
                            arrayList.add(objNewInstance);
                            if (!cursorC.moveToNext()) {
                                break;
                            }
                            i6 = 0;
                        } catch (Exception e10) {
                            runestoneLogger.e("Uncaught exception occurred while parse cursor : " + e10);
                            e10.printStackTrace();
                            error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                            k9.c.l(cursorC, null);
                        }
                    }
                }
                k9.c.l(cursorC, null);
                error = new ApiResult.SUCCESS(arrayList, companion);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    k9.c.l(cursorC, th2);
                    throw th3;
                }
            }
        }
        return error.transform$sdk_release(AnonymousClass1.INSTANCE);
    }

    @Override // com.samsung.android.rubin.sdk.module.odm.RunestoneOdmModule
    public ApiResult<List<RunestoneOdmResult>, CommonCode> getOdmResult(String str, long j10, long j11) throws NoSuchMethodException {
        ApiResult error;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        gi.k.m(str, "key");
        GeneralQuery generalQuery = GeneralQuery.INSTANCE;
        Uri uriBuild = OdmProviderContract.Companion.getAUTHORITY_URI().buildUpon().appendPath("result").appendPath(str).build();
        gi.k.l(uriBuild, "OdmProviderContract.AUTH…\n                .build()");
        Cursor cursorC = w1.a.c(generalQuery, uriBuild, null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) generalQuery.getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = RunestoneOdmResult.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = RunestoneOdmResult.class.getConstructor(new Class[0]);
        if (cursorC == null) {
            error = new ApiResult.SUCCESS(arrayList, companion);
        } else {
            try {
                if (CursorExtendFunctionsKt.isAvailable(cursorC)) {
                    runestoneLogger.d("Cursor count: " + cursorC.getCount());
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
                                            k9.c.l(cursorC, null);
                                        }
                                        return error.transform$sdk_release(new C03331(j10, j11));
                                    }
                                }
                                i6++;
                                i10 = 0;
                            }
                            arrayList.add(objNewInstance);
                            if (!cursorC.moveToNext()) {
                                break;
                            }
                            i6 = 0;
                        } catch (Exception e10) {
                            runestoneLogger.e("Uncaught exception occurred while parse cursor : " + e10);
                            e10.printStackTrace();
                            error = new ApiResult.ERROR(companion.getResultNotDefinedError());
                            k9.c.l(cursorC, null);
                        }
                    }
                }
                k9.c.l(cursorC, null);
                error = new ApiResult.SUCCESS(arrayList, companion);
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    k9.c.l(cursorC, th2);
                    throw th3;
                }
            }
        }
        return error.transform$sdk_release(new C03331(j10, j11));
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }
}
