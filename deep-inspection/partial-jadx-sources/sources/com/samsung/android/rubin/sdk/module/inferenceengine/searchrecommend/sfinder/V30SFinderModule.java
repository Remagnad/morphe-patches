package com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.sfinder;

import android.net.Uri;
import android.os.Bundle;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.ApiResultNotAvailableException;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.model.SFinderCategory;
import com.samsung.android.rubin.sdk.util.BundleExtensionFunctionKt;
import com.samsung.android.rubin.sdk.util.BundleExtensionFunctionKt$parseBundle$$inlined$inject$1;
import gi.k;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.util.List;
import mm.d;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.0")
public final class V30SFinderModule implements SFinderModule {
    private final d ctx$delegate;
    private final d logger$delegate;
    private final List<Uri> uris;

    public V30SFinderModule() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V30SFinderModule$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V30SFinderModule$special$$inlined$inject$2.INSTANCE);
        this.uris = a.O(vg.a.f24554a);
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    private final um.a getLogger() {
        return (um.a) this.logger$delegate.getValue();
    }

    private final SFinderCategory queryCategories(String str) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        Bundle bundle = new Bundle();
        bundle.putString("keyword", str);
        Object obj = null;
        Bundle bundleCall = InjectorKt.getContentResolver(getCtx()).call(vg.a.f24554a, "getSFinderRecommendation", (String) null, bundle);
        if (bundleCall == null) {
            return null;
        }
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        d dVarF = k.F(BundleExtensionFunctionKt$parseBundle$$inlined$inject$1.INSTANCE);
        Field[] declaredFields = SFinderCategory.class.getDeclaredFields();
        Object objNewInstance = SFinderCategory.class.getConstructor(new Class[0]).newInstance(new Object[0]);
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
                        field.set(objNewInstance, BundleExtensionFunctionKt.get(bundleCall, strKey, type, field, contractMapperInterfaceNewInstance));
                    }
                } catch (IllegalArgumentException e3) {
                    InjectorKt.e(BundleExtensionFunctionKt.m183parseBundle$lambda0(dVarF), "Bundle parsing error -> " + e3.getMessage() + " for " + field.getName());
                    if (contractKey.isMandatory()) {
                        return (SFinderCategory) obj;
                    }
                }
            }
        }
        obj = objNewInstance;
        return (SFinderCategory) obj;
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.sfinder.SFinderModule
    public ApiResult<SFinderCategory, CommonCode> getSFinderCategories(String str) throws IllegalAccessException, ApiResultNotAvailableException, InstantiationException, InvocationTargetException {
        k.m(str, "keyword");
        SFinderCategory sFinderCategoryQueryCategories = queryCategories(str);
        if (sFinderCategoryQueryCategories != null) {
            return new ApiResult.SUCCESS(sFinderCategoryQueryCategories, CommonCode.Companion);
        }
        throw new ApiResultNotAvailableException("getSFinderCategories");
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }
}
