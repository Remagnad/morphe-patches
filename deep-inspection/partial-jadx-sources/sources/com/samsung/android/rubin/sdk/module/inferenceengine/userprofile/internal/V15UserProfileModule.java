package com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.internal;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.IntentFilter;
import android.database.Cursor;
import android.net.Uri;
import android.text.TextUtils;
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
import com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.model.PeriodType;
import com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.model.UserProfile;
import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;
import gi.k;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.List;
import k9.c;
import mm.d;
import rg.m0;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "1.5")
public final class V15UserProfileModule implements UserProfileModule {
    private final d ctx$delegate;
    private final d logger$delegate;
    private final List<Uri> uris;

    public V15UserProfileModule() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V15UserProfileModule$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V15UserProfileModule$special$$inlined$inject$2.INSTANCE);
        this.uris = a.P(m0.f21722a, m0.f21723b, m0.f21724c);
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    private final um.a getLogger() {
        return (um.a) this.logger$delegate.getValue();
    }

    private final ApiResult<List<UserProfile>, CommonCode> query(Uri uri) throws NoSuchMethodException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        Cursor cursorQuery = InjectorKt.getContentResolver(getCtx()).query(uri, null, null, null, null);
        RunestoneLogger runestoneLogger = (RunestoneLogger) getLogger().mo181invoke();
        CommonCode.Companion companion = CommonCode.Companion;
        ArrayList arrayList = new ArrayList();
        Field[] declaredFields = UserProfile.class.getDeclaredFields();
        int i6 = 0;
        Constructor constructor2 = UserProfile.class.getConstructor(new Class[0]);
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

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.internal.UserProfileModule
    public ApiResult<List<UserProfile>, CommonCode> getAllUserProfiles() {
        Uri uri = m0.f21722a;
        k.l(uri, "CONTENT_URI");
        return query(uri);
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.internal.UserProfileModule
    public ApiResult<List<UserProfile>, CommonCode> getUserProfiles(PeriodType periodType) {
        k.m(periodType, "periodType");
        Uri uriWithAppendedPath = Uri.withAppendedPath(m0.f21723b, periodType.name());
        k.l(uriWithAppendedPath, "withAppendedPath(\n      …odType.name\n            )");
        return query(uriWithAppendedPath);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.internal.UserProfileModule
    public ApiResult<BroadcastReceiver, CommonCode> registerListener(um.a aVar) {
        RunestoneBroadcastReceiver runestoneBroadcastReceiverE = w1.a.e(aVar, "onReceived", aVar);
        IntentFilter intentFilterA = w1.a.a("android.intent.action.PROVIDER_CHANGED", "content", "com.samsung.android.rubin.userprofile", null);
        intentFilterA.addDataPath("/user_profile.*", 2);
        ((Context) getCtx().mo181invoke()).registerReceiver(runestoneBroadcastReceiverE, intentFilterA);
        return new ApiResult.SUCCESS(runestoneBroadcastReceiverE, CommonCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.internal.UserProfileModule
    public ApiResult<List<UserProfile>, CommonCode> getUserProfiles(String str) {
        k.m(str, "category");
        Uri uriWithAppendedPath = Uri.withAppendedPath(m0.f21724c, str);
        k.l(uriWithAppendedPath, "withAppendedPath(\n      …   category\n            )");
        return query(uriWithAppendedPath);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.internal.UserProfileModule
    public ApiResult<List<UserProfile>, CommonCode> getUserProfiles(PeriodType periodType, String str) {
        Uri uriWithAppendedPath;
        k.m(periodType, "periodType");
        k.m(str, "category");
        if (periodType == PeriodType.UNKNOWN_TYPE) {
            return new ApiResult.ERROR(CommonCode.Companion.getResultNotDefinedError());
        }
        if (periodType == PeriodType.ALL) {
            if (TextUtils.isEmpty(str)) {
                uriWithAppendedPath = m0.f21722a;
            } else {
                uriWithAppendedPath = Uri.withAppendedPath(m0.f21724c, str);
            }
        } else if (TextUtils.isEmpty(str)) {
            uriWithAppendedPath = Uri.withAppendedPath(m0.f21723b, periodType.name());
        } else {
            uriWithAppendedPath = Uri.withAppendedPath(m0.f21725d, periodType.name() + '/' + str);
        }
        k.l(uriWithAppendedPath, "uri");
        return query(uriWithAppendedPath);
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.userprofile.internal.UserProfileModule
    public ApiResult<List<String>, CommonCode> getUserProfiles(String str, String str2) {
        k.m(str, "category");
        k.m(str2, "projection");
        Cursor cursorQuery = InjectorKt.getContentResolver(getCtx()).query(Uri.withAppendedPath(m0.f21724c, str), new String[]{str2}, null, null, null);
        if (cursorQuery == null) {
            return new ApiResult.ERROR(CommonCode.Companion.getResultNotDefinedError());
        }
        ArrayList arrayList = new ArrayList();
        try {
            if (CursorExtendFunctionsKt.isAvailable(cursorQuery)) {
                ((RunestoneLogger) getLogger().mo181invoke()).d("Cursor count: " + cursorQuery.getCount());
                do {
                    try {
                        arrayList.add(cursorQuery.getString(cursorQuery.getColumnIndexOrThrow(str2)));
                    } catch (Exception e3) {
                        ((RunestoneLogger) getLogger().mo181invoke()).e("Uncaught exception occurred while parse cursor : " + e3);
                        e3.printStackTrace();
                        ApiResult.ERROR error = new ApiResult.ERROR(CommonCode.Companion.getResultNotDefinedError());
                        c.l(cursorQuery, null);
                        return error;
                    }
                } while (cursorQuery.moveToNext());
            }
            c.l(cursorQuery, null);
            return new ApiResult.SUCCESS(arrayList, CommonCode.Companion);
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                c.l(cursorQuery, th2);
                throw th3;
            }
        }
    }
}
