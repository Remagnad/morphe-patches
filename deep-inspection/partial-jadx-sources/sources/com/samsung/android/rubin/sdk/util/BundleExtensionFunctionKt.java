package com.samsung.android.rubin.sdk.util;

import android.os.Bundle;
import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import dn.n;
import gi.k;
import java.lang.reflect.Field;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import mm.d;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class BundleExtensionFunctionKt {
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:83:0x015b  */
    /* JADX WARN: Code duplicated, block: B:88:0x0167  */
    /* JADX WARN: Code duplicated, block: B:90:0x016c  */
    /* JADX WARN: Code duplicated, block: B:96:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x0069, code lost:
    
        if (r7.equals("Double") != false) goto L78;
     */
    /* JADX WARN: Code restructure failed: missing block: B:32:0x0073, code lost:
    
        if (r7.equals("Boolean") != false) goto L42;
     */
    /* JADX WARN: Code restructure failed: missing block: B:35:0x007c, code lost:
    
        if (r7.equals("float") != false) goto L39;
     */
    /* JADX WARN: Code restructure failed: missing block: B:38:0x0085, code lost:
    
        if (r7.equals("Float") != false) goto L39;
     */
    /* JADX WARN: Code restructure failed: missing block: B:39:0x0087, code lost:
    
        r5 = java.lang.Float.valueOf(r5.getFloat(r6));
     */
    /* JADX WARN: Code restructure failed: missing block: B:41:0x0097, code lost:
    
        if (r7.equals("boolean") != false) goto L42;
     */
    /* JADX WARN: Code restructure failed: missing block: B:42:0x0099, code lost:
    
        r5 = java.lang.Boolean.valueOf(r5.getBoolean(r6));
     */
    /* JADX WARN: Code restructure failed: missing block: B:44:0x00a9, code lost:
    
        if (r7.equals(com.honeyspace.common.log.SALoggingUtils.SA_VALUE_LONG) != false) goto L48;
     */
    /* JADX WARN: Code restructure failed: missing block: B:47:0x00b2, code lost:
    
        if (r7.equals("Long") != false) goto L48;
     */
    /* JADX WARN: Code restructure failed: missing block: B:48:0x00b4, code lost:
    
        r5 = java.lang.Long.valueOf(r5.getLong(r6));
     */
    /* JADX WARN: Code restructure failed: missing block: B:71:0x0128, code lost:
    
        if (r7.equals("int") != false) goto L75;
     */
    /* JADX WARN: Code restructure failed: missing block: B:74:0x0131, code lost:
    
        if (r7.equals("Integer") != false) goto L75;
     */
    /* JADX WARN: Code restructure failed: missing block: B:75:0x0133, code lost:
    
        r5 = java.lang.Integer.valueOf(r5.getInt(r6));
     */
    /* JADX WARN: Code restructure failed: missing block: B:77:0x0142, code lost:
    
        if (r7.equals("double") != false) goto L78;
     */
    /* JADX WARN: Code restructure failed: missing block: B:78:0x0144, code lost:
    
        r5 = java.lang.Double.valueOf(r5.getDouble(r6));
     */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final <T> Object get(Bundle bundle, String str, Class<T> cls, Field field, ContractMapperInterface<Object, Object> contractMapperInterface) {
        Object string;
        Type[] actualTypeArguments;
        Type[] actualTypeArguments2;
        Type[] genericInterfaces;
        k.m(bundle, "<this>");
        k.m(str, "key");
        k.m(cls, "clazz");
        k.m(field, "field");
        if (!bundle.keySet().contains(str)) {
            throw new IllegalArgumentException("Not exist key : ".concat(str));
        }
        boolean z2 = false;
        Type type = (contractMapperInterface == null || (genericInterfaces = contractMapperInterface.getClass().getGenericInterfaces()) == null) ? null : genericInterfaces[0];
        ParameterizedType parameterizedType = type instanceof ParameterizedType ? (ParameterizedType) type : null;
        Type type2 = (parameterizedType == null || (actualTypeArguments2 = parameterizedType.getActualTypeArguments()) == null) ? null : actualTypeArguments2[0];
        String simpleName = (type2 == null || !contractMapperInterface.isEnableToBundle()) ? cls.getSimpleName() : ((Class) type2).getSimpleName();
        switch (simpleName.hashCode()) {
            case -1808118735:
                if (simpleName.equals("String")) {
                    string = bundle.getString(str);
                    if (string != null) {
                        throw new IllegalArgumentException("Not exist key : ".concat(str));
                    }
                    if (contractMapperInterface != null && contractMapperInterface.isEnableToBundle()) {
                        z2 = true;
                    }
                    if (z2) {
                        return contractMapperInterface.map(string);
                    }
                    return string;
                }
                throw new IllegalArgumentException("Unsupported type : ".concat(simpleName));
            case -1325958191:
                break;
            case -672261858:
                break;
            case 104431:
                break;
            case 2368702:
                if (simpleName.equals("List")) {
                    Type genericType = field.getGenericType();
                    ParameterizedType parameterizedType2 = genericType instanceof ParameterizedType ? (ParameterizedType) genericType : null;
                    Type type3 = (parameterizedType2 == null || (actualTypeArguments = parameterizedType2.getActualTypeArguments()) == null) ? null : actualTypeArguments[0];
                    String realTypeName = type3 != null ? getRealTypeName(type3) : null;
                    if (k.d(realTypeName, String.class.getName())) {
                        string = bundle.getStringArrayList(str);
                    } else {
                        if (!k.d(realTypeName, Integer.class.getName())) {
                            throw new IllegalArgumentException("Generic type of list not supported - key(" + str + ") / " + type3);
                        }
                        string = bundle.getIntegerArrayList(str);
                    }
                    if (string != null) {
                        throw new IllegalArgumentException("Not exist key : ".concat(str));
                    }
                    if (contractMapperInterface != null) {
                        z2 = true;
                    }
                    if (z2) {
                        return contractMapperInterface.map(string);
                    }
                    return string;
                }
                throw new IllegalArgumentException("Unsupported type : ".concat(simpleName));
            case 2374300:
                break;
            case 3327612:
                break;
            case 64711720:
                break;
            case 67973692:
                break;
            case 97526364:
                break;
            case 1729365000:
                break;
            case 2052876273:
                break;
            default:
                throw new IllegalArgumentException("Unsupported type : ".concat(simpleName));
        }
    }

    public static /* synthetic */ Object get$default(Bundle bundle, String str, Class cls, Field field, ContractMapperInterface contractMapperInterface, int i6, Object obj) {
        if ((i6 & 8) != 0) {
            contractMapperInterface = null;
        }
        return get(bundle, str, cls, field, contractMapperInterface);
    }

    private static final String getRealTypeName(Type type) {
        String string = type.toString();
        k.m(string, "<this>");
        if (!n.E0(string, "class ")) {
            return string;
        }
        String strSubstring = string.substring("class ".length());
        k.l(strSubstring, "this as java.lang.String).substring(startIndex)");
        return strSubstring;
    }

    public static final <T> T parseBundle(Bundle bundle) {
        k.m(bundle, "bundle");
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        k.F(BundleExtensionFunctionKt$parseBundle$$inlined$inject$1.INSTANCE);
        k.Y();
        throw null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX INFO: renamed from: parseBundle$lambda-0, reason: not valid java name */
    public static final a m183parseBundle$lambda0(d dVar) {
        return (a) dVar.getValue();
    }
}
