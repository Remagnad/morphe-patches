package com.samsung.android.rubin.sdk.module.state.provider;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import com.samsung.android.rubin.sdk.RunestoneSDK;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.ApiResultNotAvailableException;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneAdditionalState;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneEnableCondition;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneOperationMode;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneState;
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
@RequireRunestone(version = "1.5")
public class V15RunestoneStateModule implements RunestoneStateModule {
    private final d injectContext$delegate;
    private final d logger$delegate;
    private final List<Uri> uris;

    public V15RunestoneStateModule() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.injectContext$delegate = k.F(V15RunestoneStateModule$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V15RunestoneStateModule$special$$inlined$inject$2.INSTANCE);
        this.uris = a.O(og.a.f19407a);
    }

    private final RunestoneOperationMode getRunestoneOperationModeInternal() throws IllegalAccessException, InstantiationException, InvocationTargetException {
        Boolean boolIsDeviceRunestoneSupported;
        RunestoneState runestoneStateInternal = getRunestoneStateInternal();
        boolean zBooleanValue = false;
        boolean z2 = (runestoneStateInternal != null ? runestoneStateInternal.getCurrentRubinState() : null) == RunestoneEnableCondition.OK;
        if (runestoneStateInternal != null && (boolIsDeviceRunestoneSupported = runestoneStateInternal.isDeviceRunestoneSupported()) != null) {
            zBooleanValue = boolIsDeviceRunestoneSupported.booleanValue();
        }
        return RunestoneOperationMode.Companion.getMode$sdk_release(z2, zBooleanValue);
    }

    private final RunestoneState getRunestoneStateInternal() throws IllegalAccessException, InstantiationException, InvocationTargetException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        Object obj = null;
        Bundle bundleCall = InjectorKt.getContentResolver(getInjectContext$sdk_release()).call(og.a.f19407a, "getRubinState", (String) null, (Bundle) null);
        if (bundleCall == null) {
            return null;
        }
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        d dVarF = k.F(BundleExtensionFunctionKt$parseBundle$$inlined$inject$1.INSTANCE);
        Field[] declaredFields = RunestoneState.class.getDeclaredFields();
        Object objNewInstance = RunestoneState.class.getConstructor(new Class[0]).newInstance(new Object[0]);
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
                        return (RunestoneState) obj;
                    }
                }
            }
        }
        obj = objNewInstance;
        return (RunestoneState) obj;
    }

    @Override // com.samsung.android.rubin.sdk.module.state.provider.RunestoneStateModule
    public ApiResult<RunestoneAdditionalState, CommonCode> getAdditionalRunestoneState() {
        return new ApiResult.ERROR(CommonCode.RESULT_NOT_SUPPORTED_RUNESTONE_VERSION);
    }

    public final um.a getInjectContext$sdk_release() {
        return (um.a) this.injectContext$delegate.getValue();
    }

    public final um.a getLogger$sdk_release() {
        return (um.a) this.logger$delegate.getValue();
    }

    @Override // com.samsung.android.rubin.sdk.module.state.provider.RunestoneStateModule
    public ApiResult<RunestoneOperationMode, CommonCode> getRunestoneOperationMode() {
        return new ApiResult.SUCCESS(getRunestoneOperationModeInternal(), CommonCode.Companion);
    }

    @Override // com.samsung.android.rubin.sdk.module.state.provider.RunestoneStateModule
    public ApiResult<RunestoneState, CommonCode> getRunestoneState() throws IllegalAccessException, ApiResultNotAvailableException, InstantiationException, InvocationTargetException {
        RunestoneState runestoneStateInternal = getRunestoneStateInternal();
        if (runestoneStateInternal != null) {
            return new ApiResult.SUCCESS(runestoneStateInternal, CommonCode.Companion);
        }
        throw new ApiResultNotAvailableException("getRunestoneState");
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }

    @Override // com.samsung.android.rubin.sdk.module.state.provider.RunestoneStateModule
    public ApiResult<Boolean, CommonCode> isRunestoneAvailable() {
        return new ApiResult.SUCCESS(Boolean.valueOf(RunestoneSDK.INSTANCE.isRunestonePackageAvailable((Context) getInjectContext$sdk_release().mo181invoke()) && getRunestoneOperationModeInternal() != RunestoneOperationMode.UNAVAILABLE), CommonCode.Companion);
    }
}
