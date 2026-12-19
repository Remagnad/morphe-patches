package com.samsung.android.rubin.sdk.common.result;

import androidx.fragment.app.y;
import gi.k;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public interface RunestoneApiResultCode<T> {
    public static final Companion Companion = Companion.$$INSTANCE;
    public static final int NOT_RUNESTONE_API_RETURN = -1;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        public static final int NOT_RUNESTONE_API_RETURN = -1;

        private Companion() {
        }
    }

    public static final class DefaultImpls {
        public static <T> T mapToCode(RunestoneApiResultCode<T> runestoneApiResultCode, CommonCode commonCode) {
            k.m(commonCode, "commonCode");
            int i6 = WhenMappings.$EnumSwitchMapping$0[commonCode.ordinal()];
            if (i6 == 1) {
                return runestoneApiResultCode.getResultSuccess();
            }
            if (i6 == 2) {
                return runestoneApiResultCode.getResultNotAllowedPackage();
            }
            if (i6 == 3) {
                return runestoneApiResultCode.getResultRunestoneNotAvailable();
            }
            if (i6 == 4) {
                return runestoneApiResultCode.getResultNotDefinedError();
            }
            if (i6 == 5) {
                return runestoneApiResultCode.getResultNotSupportedRunestoneVersion();
            }
            throw new y();
        }

        public static <T> ApiResult<n, T> toApiResult(RunestoneApiResultCode<T> runestoneApiResultCode, int i6) {
            T tFromContractCode = runestoneApiResultCode.fromContractCode(i6);
            return k.d(tFromContractCode, runestoneApiResultCode.getResultSuccess()) ? new ApiResult.SUCCESS(n.f17980a, runestoneApiResultCode) : new ApiResult.ERROR(tFromContractCode);
        }
    }

    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[CommonCode.values().length];
            try {
                iArr[CommonCode.RESULT_SUCCESS.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                iArr[CommonCode.RESULT_NOT_ALLOWED_PACKAGE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                iArr[CommonCode.RESULT_RUNESTONE_NOT_AVAILABLE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                iArr[CommonCode.RESULT_NOT_DEFINED_ERROR.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                iArr[CommonCode.RESULT_NOT_SUPPORTED_RUNESTONE_VERSION.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    T fromContractCode(int i6);

    T getResultNotAllowedPackage();

    T getResultNotDefinedError();

    T getResultNotSupportedRunestoneVersion();

    T getResultRunestoneNotAvailable();

    T getResultSuccess();

    T mapToCode(CommonCode commonCode);

    ApiResult<n, T> toApiResult(int i6);
}
