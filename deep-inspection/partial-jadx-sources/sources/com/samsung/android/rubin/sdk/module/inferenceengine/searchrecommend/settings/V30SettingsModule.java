package com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.settings;

import android.net.Uri;
import android.os.Bundle;
import com.honeyspace.common.log.SALogging;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import com.samsung.android.rubin.sdk.common.RequireRunestone;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.ApiResultNotAvailableException;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.model.SettingsMenu;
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
public final class V30SettingsModule implements SettingsModule {
    private final d ctx$delegate;
    private final d logger$delegate;
    private final List<Uri> uris;

    public V30SettingsModule() {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        this.ctx$delegate = k.F(V30SettingsModule$special$$inlined$inject$1.INSTANCE);
        this.logger$delegate = k.F(V30SettingsModule$special$$inlined$inject$2.INSTANCE);
        this.uris = a.O(vg.a.f24554a);
    }

    private final um.a getCtx() {
        return (um.a) this.ctx$delegate.getValue();
    }

    private final um.a getLogger() {
        return (um.a) this.logger$delegate.getValue();
    }

    private final SettingsMenu queryMenus(String str) throws IllegalAccessException, InstantiationException, InvocationTargetException {
        Constructor<? extends ContractMapperInterface<?, ?>> constructor;
        Bundle bundle = new Bundle();
        bundle.putString(SALogging.Constants.Detail.KEY_TYPE, str);
        Object obj = null;
        Bundle bundleCall = InjectorKt.getContentResolver(getCtx()).call(vg.a.f24554a, "getSettingsRecommendation", (String) null, bundle);
        if (bundleCall == null) {
            return null;
        }
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        d dVarF = k.F(BundleExtensionFunctionKt$parseBundle$$inlined$inject$1.INSTANCE);
        Field[] declaredFields = SettingsMenu.class.getDeclaredFields();
        Object objNewInstance = SettingsMenu.class.getConstructor(new Class[0]).newInstance(new Object[0]);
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
                        return (SettingsMenu) obj;
                    }
                }
            }
        }
        obj = objNewInstance;
        return (SettingsMenu) obj;
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.settings.SettingsModule
    public ApiResult<SettingsMenu, CommonCode> getGlobalMenus() throws IllegalAccessException, ApiResultNotAvailableException, InstantiationException, InvocationTargetException {
        SettingsMenu settingsMenuQueryMenus = queryMenus("global");
        if (settingsMenuQueryMenus != null) {
            return new ApiResult.SUCCESS(settingsMenuQueryMenus, CommonCode.Companion);
        }
        throw new ApiResultNotAvailableException("getPersonalMenus");
    }

    @Override // com.samsung.android.rubin.sdk.module.inferenceengine.searchrecommend.settings.SettingsModule
    public ApiResult<SettingsMenu, CommonCode> getPersonalMenus() throws IllegalAccessException, ApiResultNotAvailableException, InstantiationException, InvocationTargetException {
        SettingsMenu settingsMenuQueryMenus = queryMenus("personal");
        if (settingsMenuQueryMenus != null) {
            return new ApiResult.SUCCESS(settingsMenuQueryMenus, CommonCode.Companion);
        }
        throw new ApiResultNotAvailableException("getPersonalMenus");
    }

    @Override // com.samsung.android.rubin.sdk.common.UsingUri
    public List<Uri> getUris() {
        return this.uris;
    }
}
