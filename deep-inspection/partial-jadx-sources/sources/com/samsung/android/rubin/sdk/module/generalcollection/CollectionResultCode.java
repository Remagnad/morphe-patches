package com.samsung.android.rubin.sdk.module.generalcollection;

import com.samsung.android.rubin.sdk.common.result.ApiResult;
import com.samsung.android.rubin.sdk.common.result.CommonCode;
import com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode;
import com.samsung.android.rubin.sdk.common.servicelocator.InjectorKt;
import com.samsung.android.rubin.sdk.common.servicelocator.RunestoneSdkSL;
import kotlin.jvm.internal.f;
import mm.n;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r0v0 com.samsung.android.rubin.sdk.module.generalcollection.CollectionResultCode, still in use, count: 1, list:
  (r0v0 com.samsung.android.rubin.sdk.module.generalcollection.CollectionResultCode) from 0x0072: SPUT (r0v0 com.samsung.android.rubin.sdk.module.generalcollection.CollectionResultCode) com.samsung.android.rubin.sdk.module.generalcollection.CollectionResultCode.resultSuccess com.samsung.android.rubin.sdk.module.generalcollection.CollectionResultCode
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
public final class CollectionResultCode {
    RESULT_SUCCESS(1),
    RESULT_FAIL_OTHERS(9),
    RESULT_NOT_PERMITTED_PACKAGE(100),
    RESULT_NOT_DEFINED_METHOD(101),
    RESULT_ICS_DISABLED(102),
    RESULT_NOT_ALLOWED_PACKAGE(-1),
    RESULT_RUNESTONE_NOT_AVAILABLE(-1),
    RESULT_NOT_DEFINED_ERROR(-1),
    RESULT_NOT_SUPPORTED_RUNESTONE_VERSION(-1);

    private final int contractCode;
    public static final Companion Companion = new Companion(null);
    private static final CollectionResultCode resultSuccess = new CollectionResultCode(1);
    private static final CollectionResultCode resultNotAllowedPackage = new CollectionResultCode(-1);
    private static final CollectionResultCode resultRunestoneNotAvailable = new CollectionResultCode(-1);
    private static final CollectionResultCode resultNotDefinedError = new CollectionResultCode(-1);
    private static final CollectionResultCode resultNotSupportedRunestoneVersion = new CollectionResultCode(-1);

    public static final class Companion implements RunestoneApiResultCode<CollectionResultCode> {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CollectionResultCode mapToCode(CommonCode commonCode) {
            return (CollectionResultCode) RunestoneApiResultCode.DefaultImpls.mapToCode(this, commonCode);
        }

        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public ApiResult<n, CollectionResultCode> toApiResult(int i6) {
            return RunestoneApiResultCode.DefaultImpls.toApiResult(this, i6);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CollectionResultCode fromContractCode(int i6) {
            CollectionResultCode collectionResultCode;
            CollectionResultCode[] collectionResultCodeArrValues = CollectionResultCode.values();
            int length = collectionResultCodeArrValues.length;
            int i10 = 0;
            while (true) {
                if (i10 >= length) {
                    collectionResultCode = null;
                    break;
                }
                collectionResultCode = collectionResultCodeArrValues[i10];
                if (collectionResultCode.contractCode == i6) {
                    break;
                }
                i10++;
            }
            if (collectionResultCode != null) {
                return collectionResultCode;
            }
            RunestoneSdkSL runestoneSdkSL = RunestoneSdkSL.INSTANCE;
            InjectorKt.e(CollectionResultCode$Companion$fromContractCode$lambda$1$$inlined$get$1.INSTANCE, "NOT DEFINED CONTRACT CODE : " + i6);
            return CollectionResultCode.RESULT_NOT_DEFINED_ERROR;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CollectionResultCode getResultNotAllowedPackage() {
            return CollectionResultCode.resultNotAllowedPackage;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CollectionResultCode getResultNotDefinedError() {
            return CollectionResultCode.resultNotDefinedError;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CollectionResultCode getResultNotSupportedRunestoneVersion() {
            return CollectionResultCode.resultNotSupportedRunestoneVersion;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CollectionResultCode getResultRunestoneNotAvailable() {
            return CollectionResultCode.resultRunestoneNotAvailable;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.samsung.android.rubin.sdk.common.result.RunestoneApiResultCode
        public CollectionResultCode getResultSuccess() {
            return CollectionResultCode.resultSuccess;
        }
    }

    static {
    }

    private CollectionResultCode(int i6) {
        super(str, i);
        this.contractCode = i6;
    }

    public static CollectionResultCode valueOf(String str) {
        return (CollectionResultCode) Enum.valueOf(CollectionResultCode.class, str);
    }

    public static CollectionResultCode[] values() {
        return (CollectionResultCode[]) $VALUES.clone();
    }
}
