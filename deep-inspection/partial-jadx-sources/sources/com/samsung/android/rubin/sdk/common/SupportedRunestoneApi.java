package com.samsung.android.rubin.sdk.common;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import androidx.fragment.app.y;
import cn.n;
import com.samsung.android.rubin.sdk.common.condition.ChinaConditionRepository;
import com.samsung.android.rubin.sdk.common.condition.RunestoneLiteConditionRepository;
import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import com.samsung.android.rubin.sdk.module.state.RunestoneStateApi;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneAdditionalState;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneOperationMode;
import com.samsung.android.rubin.sdk.module.state.model.RunestoneState;
import gi.k;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import nm.l;
import nm.m;
import uh.a;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public interface SupportedRunestoneApi {
    public static final Companion Companion = Companion.$$INSTANCE;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        private static final List<String> uriSupportDeviceRunestone = a.P("com.samsung.android.rubin.persona.sleeppattern", "com.samsung.android.rubin.context.sleepevent");

        private Companion() {
        }
    }

    public static final class DefaultImpls {
        private static um.a getRunestoneStateInjector(SupportedRunestoneApi supportedRunestoneApi) {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            return SupportedRunestoneApi$DefaultImpls$special$$inlined$get$3.INSTANCE;
        }

        private static um.a isChinaDeviceInjector(SupportedRunestoneApi supportedRunestoneApi) {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            return SupportedRunestoneApi$DefaultImpls$special$$inlined$get$1.INSTANCE;
        }

        public static boolean isChinaSupported(SupportedRunestoneApi supportedRunestoneApi) {
            return true;
        }

        public static boolean isFeatureSupportDeviceRunestone(SupportedRunestoneApi supportedRunestoneApi) {
            List<Boolean> listIsUriSupportDeviceRunestoneList = isUriSupportDeviceRunestoneList(supportedRunestoneApi);
            if ((listIsUriSupportDeviceRunestoneList instanceof Collection) && listIsUriSupportDeviceRunestoneList.isEmpty()) {
                return true;
            }
            Iterator<T> it = listIsUriSupportDeviceRunestoneList.iterator();
            while (it.hasNext()) {
                if (!((Boolean) it.next()).booleanValue()) {
                    return false;
                }
            }
            return true;
        }

        public static boolean isFullySupported(SupportedRunestoneApi supportedRunestoneApi) {
            if (((ChinaConditionRepository) isChinaDeviceInjector(supportedRunestoneApi).mo181invoke()).isChinaDevice() && !supportedRunestoneApi.isChinaSupported()) {
                RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
                InjectorKt.i(SupportedRunestoneApi$DefaultImpls$isFullySupported$lambda$5$$inlined$get$1.INSTANCE, "CN device check -> false");
                return false;
            }
            RunestoneLiteConditionRepository runestoneLiteConditionRepository = (RunestoneLiteConditionRepository) isRunestoneLiteInjector(supportedRunestoneApi).mo181invoke();
            RunestoneSdkSL runestoneSdkSL2 = RunestoneSdkSL.INSTANCE;
            if (runestoneLiteConditionRepository.isLiteVersion((Context) SupportedRunestoneApi$DefaultImpls$isFullySupported$$inlined$get$1.INSTANCE.mo181invoke()) && !supportedRunestoneApi.isRunestoneLiteSupported()) {
                InjectorKt.i(SupportedRunestoneApi$DefaultImpls$isFullySupported$lambda$6$$inlined$get$1.INSTANCE, "RunestoneLite check -> false");
                return false;
            }
            if (!isModuleSupportedList(supportedRunestoneApi).contains(Boolean.FALSE)) {
                return true;
            }
            InjectorKt.i(SupportedRunestoneApi$DefaultImpls$isFullySupported$lambda$7$$inlined$get$1.INSTANCE, "Module support list check -> false");
            return false;
        }

        private static List<Boolean> isModuleSupportedList(SupportedRunestoneApi supportedRunestoneApi) {
            List<Object> modules = supportedRunestoneApi.getModules();
            ArrayList arrayList = new ArrayList(n.u0(modules, 10));
            Iterator<T> it = modules.iterator();
            while (it.hasNext()) {
                arrayList.add(Boolean.valueOf(it.next() != null));
            }
            return arrayList;
        }

        public static boolean isPartiallySupported(SupportedRunestoneApi supportedRunestoneApi) {
            if (((ChinaConditionRepository) isChinaDeviceInjector(supportedRunestoneApi).mo181invoke()).isChinaDevice() && !supportedRunestoneApi.isChinaSupported()) {
                return false;
            }
            RunestoneLiteConditionRepository runestoneLiteConditionRepository = (RunestoneLiteConditionRepository) isRunestoneLiteInjector(supportedRunestoneApi).mo181invoke();
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            return (!runestoneLiteConditionRepository.isLiteVersion((Context) SupportedRunestoneApi$DefaultImpls$isPartiallySupported$$inlined$get$1.INSTANCE.mo181invoke()) || supportedRunestoneApi.isRunestoneLiteSupported()) && isModuleSupportedList(supportedRunestoneApi).contains(Boolean.TRUE);
        }

        private static um.a isRunestoneLiteInjector(SupportedRunestoneApi supportedRunestoneApi) {
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            return SupportedRunestoneApi$DefaultImpls$special$$inlined$get$2.INSTANCE;
        }

        public static boolean isRunestoneLiteSupported(SupportedRunestoneApi supportedRunestoneApi) {
            return true;
        }

        public static boolean isTurnedOn(SupportedRunestoneApi supportedRunestoneApi) {
            RunestoneOperationMode runestoneOperationMode;
            boolean zD;
            c cVar = (c) getRunestoneStateInjector(supportedRunestoneApi).mo181invoke();
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            RunestoneStateApi runestoneStateApi = (RunestoneStateApi) cVar.invoke(SupportedRunestoneApi$DefaultImpls$isTurnedOn$$inlined$get$1.INSTANCE.mo181invoke());
            ApiResult<RunestoneOperationMode, CommonCode> runestoneOperationMode2 = runestoneStateApi.getRunestoneOperationMode();
            if (runestoneOperationMode2 instanceof ApiResult.SUCCESS) {
                runestoneOperationMode = (RunestoneOperationMode) ((ApiResult.SUCCESS) runestoneOperationMode2).getData();
            } else {
                if (!(runestoneOperationMode2 instanceof ApiResult.ERROR)) {
                    throw new y();
                }
                runestoneOperationMode = RunestoneOperationMode.UNAVAILABLE;
            }
            ApiResult<RunestoneState, CommonCode> runestoneState = runestoneStateApi.getRunestoneState();
            if (!(runestoneState instanceof ApiResult.SUCCESS)) {
                if (runestoneState instanceof ApiResult.ERROR) {
                    return false;
                }
                throw new y();
            }
            RunestoneState runestoneState2 = (RunestoneState) ((ApiResult.SUCCESS) runestoneState).getData();
            ApiResult<RunestoneAdditionalState, CommonCode> runestoneAdditionalState$sdk_release = runestoneStateApi.getRunestoneAdditionalState$sdk_release();
            if (!(runestoneAdditionalState$sdk_release instanceof ApiResult.SUCCESS)) {
                if (runestoneAdditionalState$sdk_release instanceof ApiResult.ERROR) {
                    return runestoneAdditionalState$sdk_release.getCode() == CommonCode.RESULT_NOT_SUPPORTED_RUNESTONE_VERSION;
                }
                throw new y();
            }
            RunestoneAdditionalState runestoneAdditionalState = (RunestoneAdditionalState) ((ApiResult.SUCCESS) runestoneAdditionalState$sdk_release).getData();
            if (!(runestoneAdditionalState != null ? k.d(runestoneAdditionalState.isAllPermissionsGranted(), Boolean.TRUE) : false)) {
                return false;
            }
            Boolean boolIsAltUiPermitted = runestoneAdditionalState.isAltUiPermitted();
            Boolean bool = Boolean.TRUE;
            if (!k.d(boolIsAltUiPermitted, bool)) {
                return false;
            }
            int i6 = WhenMappings.$EnumSwitchMapping$0[runestoneOperationMode.ordinal()];
            if (i6 == 1 || i6 == 2) {
                zD = k.d(runestoneState2.isEnabledInSupportedApps(), bool);
            } else {
                zD = i6 != 3 ? false : supportedRunestoneApi.isFeatureSupportDeviceRunestone();
            }
            return zD;
        }

        private static List<Boolean> isUriSupportDeviceRunestoneList(SupportedRunestoneApi supportedRunestoneApi) {
            List<Object> modules = supportedRunestoneApi.getModules();
            ArrayList arrayList = new ArrayList();
            for (Object obj : modules) {
                l.x0(obj instanceof UsingUri ? ((UsingUri) obj).getUris() : a.O(UsingUri.Companion.getNOT_USING_URI()), arrayList);
            }
            ArrayList arrayList2 = new ArrayList(n.u0(arrayList, 10));
            Iterator it = arrayList.iterator();
            while (it.hasNext()) {
                arrayList2.add(((Uri) it.next()).toString());
            }
            List<String> listE0 = m.E0(arrayList2);
            ArrayList arrayList3 = new ArrayList(n.u0(listE0, 10));
            for (String str : listE0) {
                RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
                SupportedRunestoneApi$DefaultImpls$_get_isUriSupportDeviceRunestoneList_$lambda$4$$inlined$get$1 supportedRunestoneApi$DefaultImpls$_get_isUriSupportDeviceRunestoneList_$lambda$4$$inlined$get$1 = SupportedRunestoneApi$DefaultImpls$_get_isUriSupportDeviceRunestoneList_$lambda$4$$inlined$get$1.INSTANCE;
                k.l(str, "uri");
                boolean z2 = true;
                if (str.length() > 0) {
                    Bundle bundleCall = InjectorKt.getContentResolver(supportedRunestoneApi$DefaultImpls$_get_isUriSupportDeviceRunestoneList_$lambda$4$$inlined$get$1).call(og.a.f19407a, "isFeatureSupportDeviceRunestone", str, (Bundle) null);
                    if (!k.d(bundleCall != null ? Boolean.valueOf(bundleCall.containsKey("feature_support_device_runestone")) : null, Boolean.TRUE)) {
                        List list = Companion.uriSupportDeviceRunestone;
                        if (!(list instanceof Collection) || !list.isEmpty()) {
                            Iterator it2 = list.iterator();
                            do {
                                if (!it2.hasNext()) {
                                    z2 = false;
                                    break;
                                }
                            } while (!dn.n.h0(str, (String) it2.next(), false));
                        } else {
                            z2 = false;
                            break;
                            break;
                        }
                    } else {
                        z2 = bundleCall.getBoolean("feature_support_device_runestone", false);
                    }
                }
                arrayList3.add(Boolean.valueOf(z2));
            }
            return arrayList3;
        }
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[RunestoneOperationMode.values().length];
            try {
                iArr[RunestoneOperationMode.ACCOUNT.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[RunestoneOperationMode.ORIGINAL.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[RunestoneOperationMode.DEVICE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    List<Object> getModules();

    boolean isChinaSupported();

    boolean isFeatureSupportDeviceRunestone();

    boolean isFullySupported();

    boolean isPartiallySupported();

    boolean isRunestoneLiteSupported();

    boolean isTurnedOn();
}
