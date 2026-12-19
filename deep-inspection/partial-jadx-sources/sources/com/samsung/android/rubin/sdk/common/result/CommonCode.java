package com.samsung.android.rubin.sdk.common.result;

import kotlin.jvm.internal.f;
import mm.e;
import mm.n;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r0v0 com.samsung.android.rubin.sdk.common.result.CommonCode, still in use, count: 1, list:
  (r0v0 com.samsung.android.rubin.sdk.common.result.CommonCode) from 0x0040: SPUT (r0v0 com.samsung.android.rubin.sdk.common.result.CommonCode) com.samsung.android.rubin.sdk.common.result.CommonCode.resultSuccess com.samsung.android.rubin.sdk.common.result.CommonCode
	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
	at jadx.core.utils.InsnRemover.lambda$unbindInsns$1(InsnRemover.java:101)
	at java.base/java.util.ArrayList.forEach(ArrayList.java:1596)
	at jadx.core.utils.InsnRemover.unbindInsns(InsnRemover.java:100)
	at jadx.core.utils.InsnRemover.removeAllAndUnbind(InsnRemover.java:257)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:187)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes2.dex */
public final class CommonCode {
    RESULT_SUCCESS,
    RESULT_NOT_ALLOWED_PACKAGE,
    RESULT_RUNESTONE_NOT_AVAILABLE,
    RESULT_NOT_DEFINED_ERROR,
    RESULT_NOT_SUPPORTED_RUNESTONE_VERSION;

    public static final Companion Companion = new Companion(null);
    private static final CommonCode resultSuccess = new CommonCode();
    private static final CommonCode resultNotAllowedPackage = new CommonCode();
    private static final CommonCode resultRunestoneNotAvailable = new CommonCode();
    private static final CommonCode resultNotDefinedError = new CommonCode();
    private static final CommonCode resultNotSupportedRunestoneVersion = new CommonCode();

    public static final class Companion implements RunestoneApiResultCode<CommonCode> {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CommonCode mapToCode(CommonCode commonCode) {
            return (CommonCode) RunestoneApiResultCode.DefaultImpls.mapToCode(this, commonCode);
        }

        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public ApiResult<n, CommonCode> toApiResult(int i6) {
            return RunestoneApiResultCode.DefaultImpls.toApiResult(this, i6);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CommonCode fromContractCode(int i6) {
            throw new e("Cannot use this method due to CommonCode does not come from contract");
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CommonCode getResultNotAllowedPackage() {
            return CommonCode.resultNotAllowedPackage;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CommonCode getResultNotDefinedError() {
            return CommonCode.resultNotDefinedError;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CommonCode getResultNotSupportedRunestoneVersion() {
            return CommonCode.resultNotSupportedRunestoneVersion;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CommonCode getResultRunestoneNotAvailable() {
            return CommonCode.resultRunestoneNotAvailable;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CommonCode getResultSuccess() {
            return CommonCode.resultSuccess;
        }
    }

    static {
    }

    private CommonCode() {
        super(str, i);
    }

    public static CommonCode valueOf(String str) {
        return (CommonCode) Enum.valueOf(CommonCode.class, str);
    }

    public static CommonCode[] values() {
        return (CommonCode[]) $VALUES.clone();
    }
}
