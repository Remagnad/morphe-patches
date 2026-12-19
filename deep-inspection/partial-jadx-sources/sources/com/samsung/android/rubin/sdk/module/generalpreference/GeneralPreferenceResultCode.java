package com.samsung.android.rubin.sdk.module.generalpreference;

import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import gi.k;
import kotlin.jvm.internal.f;
import mm.d;
import mm.n;
import um.a;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r0v0 com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode, still in use, count: 1, list:
  (r0v0 com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode) from 0x0097: SPUT (r0v0 com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode) com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode.resultSuccess com.samsung.android.rubin.sdk.module.generalpreference.GeneralPreferenceResultCode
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
public final class GeneralPreferenceResultCode {
    RESULT_SUCCESS(1),
    RESULT_FAIL_EMPTY_MODEL(2),
    RESULT_FAIL_EMPTY_LABELS(3),
    RESULT_FAIL_EMPTY_FEATURES(4),
    RESULT_FAIL_EMPTY_RESULT(5),
    RESULT_FAIL_SCRIPT_MODE(8),
    RESULT_FAIL_OTHERS(9),
    RESULT_NOT_PERMITTED_PACKAGE(100),
    RESULT_NOT_ALLOWED_PACKAGE(-1),
    RESULT_RUNESTONE_NOT_AVAILABLE(-1),
    RESULT_NOT_DEFINED_ERROR(-1),
    RESULT_NOT_SUPPORTED_RUNESTONE_VERSION(-1);

    private static final d logger$delegate;
    private static final GeneralPreferenceResultCode resultNotAllowedPackage;
    private static final GeneralPreferenceResultCode resultNotDefinedError;
    private static final GeneralPreferenceResultCode resultNotSupportedRunestoneVersion;
    private static final GeneralPreferenceResultCode resultRunestoneNotAvailable;
    private static final GeneralPreferenceResultCode resultSuccess;
    private final int contractCode;
    public static final Companion Companion = new Companion(null);

    public static final class Companion implements RunestoneApiResultCode<GeneralPreferenceResultCode> {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final a getLogger() {
            return (a) GeneralPreferenceResultCode.logger$delegate.getValue();
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public GeneralPreferenceResultCode mapToCode(CommonCode commonCode) {
            return (GeneralPreferenceResultCode) RunestoneApiResultCode.DefaultImpls.mapToCode(this, commonCode);
        }

        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public ApiResult<n, GeneralPreferenceResultCode> toApiResult(int i6) {
            return RunestoneApiResultCode.DefaultImpls.toApiResult(this, i6);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public GeneralPreferenceResultCode fromContractCode(int i6) {
            GeneralPreferenceResultCode generalPreferenceResultCode;
            GeneralPreferenceResultCode[] generalPreferenceResultCodeArrValues = GeneralPreferenceResultCode.values();
            int length = generalPreferenceResultCodeArrValues.length;
            int i10 = 0;
            while (true) {
                if (i10 >= length) {
                    generalPreferenceResultCode = null;
                    break;
                }
                generalPreferenceResultCode = generalPreferenceResultCodeArrValues[i10];
                if (generalPreferenceResultCode.contractCode == i6) {
                    break;
                }
                i10++;
            }
            if (generalPreferenceResultCode != null) {
                return generalPreferenceResultCode;
            }
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            InjectorKt.e(GeneralPreferenceResultCode$Companion$fromContractCode$lambda$1$$inlined$get$1.INSTANCE, "NOT DEFINED CONTRACT CODE : " + i6);
            return GeneralPreferenceResultCode.RESULT_NOT_DEFINED_ERROR;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public GeneralPreferenceResultCode getResultNotAllowedPackage() {
            return GeneralPreferenceResultCode.resultNotAllowedPackage;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public GeneralPreferenceResultCode getResultNotDefinedError() {
            return GeneralPreferenceResultCode.resultNotDefinedError;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public GeneralPreferenceResultCode getResultNotSupportedRunestoneVersion() {
            return GeneralPreferenceResultCode.resultNotSupportedRunestoneVersion;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public GeneralPreferenceResultCode getResultRunestoneNotAvailable() {
            return GeneralPreferenceResultCode.resultRunestoneNotAvailable;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public GeneralPreferenceResultCode getResultSuccess() {
            return GeneralPreferenceResultCode.resultSuccess;
        }
    }

    static {
        RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
        logger$delegate = k.F(GeneralPreferenceResultCode$special$$inlined$inject$1.INSTANCE);
        resultSuccess = new GeneralPreferenceResultCode(1);
        resultNotAllowedPackage = new GeneralPreferenceResultCode(-1);
        resultRunestoneNotAvailable = new GeneralPreferenceResultCode(-1);
        resultNotDefinedError = new GeneralPreferenceResultCode(-1);
        resultNotSupportedRunestoneVersion = new GeneralPreferenceResultCode(-1);
    }

    private GeneralPreferenceResultCode(int i6) {
        super(str, i);
        this.contractCode = i6;
    }

    public static GeneralPreferenceResultCode valueOf(String str) {
        return (GeneralPreferenceResultCode) Enum.valueOf(GeneralPreferenceResultCode.class, str);
    }

    public static GeneralPreferenceResultCode[] values() {
        return (GeneralPreferenceResultCode[]) $VALUES.clone();
    }
}
