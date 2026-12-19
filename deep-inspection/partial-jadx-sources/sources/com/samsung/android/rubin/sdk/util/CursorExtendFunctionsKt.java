package com.samsung.android.rubin.sdk.util;

import android.database.Cursor;
import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import com.samsung.android.rubin.sdk.common.RunestoneLogger;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode;
import gi.k;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.ArrayList;
import java.util.List;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class CursorExtendFunctionsKt {
    public static final String UNKNOWN = "UNKNOWN";
    public static final float UNKNOWN_CONFIDENCE = -1.0f;
    public static final long UNKNOWN_ID = -1;
    public static final String UNKNOWN_JSON_STRING = "{}";
    public static final long UNKNOWN_TIMESTAMP = -1;
    public static final int UNKNOWN_VALUE = -1;

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:26:0x0057, code lost:
    
        if (r5.equals("Double") != false) goto L48;
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x0060, code lost:
    
        if (r5.equals("float") != false) goto L33;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x0069, code lost:
    
        if (r5.equals("Float") != false) goto L33;
     */
    /* JADX WARN: Code restructure failed: missing block: B:33:0x006b, code lost:
    
        r5 = java.lang.Float.valueOf(r4.getFloat(r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x007a, code lost:
    
        if (r5.equals(com.honeyspace.common.log.SALoggingUtils.SA_VALUE_LONG) != false) goto L39;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x0083, code lost:
    
        if (r5.equals("Long") != false) goto L39;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x0085, code lost:
    
        r5 = java.lang.Long.valueOf(r4.getLong(r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x0094, code lost:
    
        if (r5.equals("int") != false) goto L45;
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x009d, code lost:
    
        if (r5.equals("Integer") != false) goto L45;
     */
    /* JADX WARN: Code restructure failed: missing block: B:45:0x009f, code lost:
    
        r5 = java.lang.Integer.valueOf(r4.getInt(r0));
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x00ae, code lost:
    
        if (r5.equals("double") != false) goto L48;
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x00b0, code lost:
    
        r5 = java.lang.Double.valueOf(r4.getDouble(r0));
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final <T> Object get(Cursor cursor, String str, Class<T> cls, ContractMapperInterface<Object, Object> contractMapperInterface) {
        Type[] actualTypeArguments;
        Type[] genericInterfaces;
        k.m(cursor, "<this>");
        k.m(str, "key");
        k.m(cls, "clazz");
        int columnIndex = cursor.getColumnIndex(str);
        if (columnIndex < 0) {
            throw new IllegalArgumentException("Key not exist : [" + str + ']');
        }
        Type type = (contractMapperInterface == null || (genericInterfaces = contractMapperInterface.getClass().getGenericInterfaces()) == null) ? null : genericInterfaces[0];
        ParameterizedType parameterizedType = type instanceof ParameterizedType ? (ParameterizedType) type : null;
        Type type2 = (parameterizedType == null || (actualTypeArguments = parameterizedType.getActualTypeArguments()) == null) ? null : actualTypeArguments[0];
        String simpleName = type2 == null ? cls.getSimpleName() : ((Class) type2).getSimpleName();
        switch (simpleName.hashCode()) {
            case -1808118735:
                if (simpleName.equals("String")) {
                    Object string = cursor.getString(columnIndex);
                    if (cursor.isNull(columnIndex)) {
                        return null;
                    }
                    if (contractMapperInterface == null) {
                        return string;
                    }
                    k.l(string, "valFromCursor");
                    return contractMapperInterface.map(string);
                }
                throw new IllegalArgumentException("Unsupported type : ".concat(simpleName));
            case -1325958191:
                break;
            case -672261858:
                break;
            case 104431:
                break;
            case 2374300:
                break;
            case 3327612:
                break;
            case 67973692:
                break;
            case 97526364:
                break;
            case 2052876273:
                break;
            default:
                throw new IllegalArgumentException("Unsupported type : ".concat(simpleName));
        }
    }

    public static /* synthetic */ Object get$default(Cursor cursor, String str, Class cls, ContractMapperInterface contractMapperInterface, int i6, Object obj) {
        if ((i6 & 4) != 0) {
            contractMapperInterface = null;
        }
        return get(cursor, str, cls, contractMapperInterface);
    }

    public static final boolean isAvailable(Cursor cursor) {
        k.m(cursor, "<this>");
        return cursor.getCount() > 0 && cursor.moveToFirst();
    }

    public static final void loopCursor(Cursor cursor, RunestoneLogger runestoneLogger, c cVar, c cVar2) {
        k.m(runestoneLogger, "logger");
        k.m(cVar, "task");
        k.m(cVar2, "onError");
        if (cursor == null) {
            return;
        }
        try {
            if (isAvailable(cursor)) {
                runestoneLogger.d("Cursor count: " + cursor.getCount());
                do {
                    try {
                        cVar.invoke(cursor);
                    } catch (Exception e3) {
                        cVar2.invoke(e3);
                    }
                } while (cursor.moveToNext());
            }
            k9.c.l(cursor, null);
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                k9.c.l(cursor, th2);
                throw th3;
            }
        }
    }

    public static final <T, ResultCode> ApiResult<List<T>, ResultCode> parseCursor(RunestoneLogger runestoneLogger, RunestoneApiResultCode<ResultCode> runestoneApiResultCode, Cursor cursor) {
        k.m(runestoneLogger, "logger");
        k.m(runestoneApiResultCode, "resultCode");
        new ArrayList();
        k.Y();
        throw null;
    }

    public static final <T, ResultCode> ApiResult<T, ResultCode> parseCursorForSingleResult(RunestoneLogger runestoneLogger, RunestoneApiResultCode<ResultCode> runestoneApiResultCode, Cursor cursor) {
        k.m(runestoneLogger, "logger");
        k.m(runestoneApiResultCode, "resultCode");
        new ArrayList();
        k.Y();
        throw null;
    }
}
