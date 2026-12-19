package com.samsung.android.rubin.sdk.module.state.provider;

import android.os.Bundle;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneAdditionalState;
import com.samsung.android.rubin.sdk.util.BundleExtensionFunctionKt;
import com.samsung.android.rubin.sdk.util.BundleExtensionFunctionKt$parseBundle$$inlined$inject$1;
import gi.k;
import java.lang.reflect.Constructor;
import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import mm.d;
import og.a;

/* JADX INFO: loaded from: classes2.dex */
@RequireRunestone(version = "3.5")
public final class V35RunestoneStateModule extends V15RunestoneStateModule {
    /* JADX WARN: Code duplicated, block: B:33:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:46:? A[RETURN, SYNTHETIC] */
    @Override // com.samsung.android.rubin.sdk.module.state.provider.V15RunestoneStateModule, com.samsung.android.rubin.sdk.module.state.provider.RunestoneStateModule
    public ApiResult<RunestoneAdditionalState, CommonCode> getAdditionalRunestoneState() throws IllegalAccessException, InstantiationException, InvocationTargetException {
        ApiResult.SUCCESS success;
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        Bundle bundleCall = InjectorKt.getContentResolver(getInjectContext$sdk_release()).call(a.f19407a, "sdk", (String) null, (Bundle) null);
        if (bundleCall != null) {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            d dVarF = k.F(BundleExtensionFunctionKt$parseBundle$$inlined$inject$1.INSTANCE);
            Field[] declaredFields = RunestoneAdditionalState.class.getDeclaredFields();
            Object objNewInstance = RunestoneAdditionalState.class.getConstructor(new Class[0]).newInstance(new Object[0]);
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
                            objNewInstance = null;
                            RunestoneAdditionalState runestoneAdditionalState = (RunestoneAdditionalState) objNewInstance;
                            success = runestoneAdditionalState != null ? new ApiResult.SUCCESS(runestoneAdditionalState, CommonCode.Companion) : null;
                            if (success != null) {
                                return success;
                            }
                            return new ApiResult.ERROR(CommonCode.RESULT_NOT_DEFINED_ERROR);
                        }
                    }
                }
            }
            RunestoneAdditionalState runestoneAdditionalState2 = (RunestoneAdditionalState) objNewInstance;
            if (runestoneAdditionalState2 != null) {
            }
            if (success != null) {
                return success;
            }
        }
        return new ApiResult.ERROR(CommonCode.RESULT_NOT_DEFINED_ERROR);
    }
}
