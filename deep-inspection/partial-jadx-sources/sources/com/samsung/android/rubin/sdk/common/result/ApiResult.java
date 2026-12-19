package com.samsung.android.rubin.sdk.common.result;

import gi.k;
import kotlin.jvm.internal.f;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public abstract class ApiResult<ResponseData, ResultCode> {
    private final ResultCode code;

    public static final class ERROR<ResponseData, ResultCode> extends ApiResult<ResponseData, ResultCode> {
        private final ResultCode code;

        public ERROR(ResultCode resultcode) {
            super(resultcode, null);
            this.code = resultcode;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ ERROR copy$default(ERROR error, Object obj, int i6, Object obj2) {
            if ((i6 & 1) != 0) {
                obj = error.getCode();
            }
            return error.copy(obj);
        }

        public final ResultCode component1() {
            return getCode();
        }

        public final ERROR<ResponseData, ResultCode> copy(ResultCode resultcode) {
            return new ERROR<>(resultcode);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof ERROR) && k.d(getCode(), ((ERROR) obj).getCode());
        }

        @Override // com.samsung.android.rubin.sdk.common.result.ApiResult
        public ResultCode getCode() {
            return this.code;
        }

        public int hashCode() {
            if (getCode() == null) {
                return 0;
            }
            return getCode().hashCode();
        }

        public String toString() {
            return "ERROR : " + getCode();
        }
    }

    public static final class SUCCESS<ResponseData, ResultCode> extends ApiResult<ResponseData, ResultCode> {
        private final ResponseData data;
        private final RunestoneApiResultCode<ResultCode> targetCode;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public SUCCESS(ResponseData responsedata, RunestoneApiResultCode<ResultCode> runestoneApiResultCode) {
            super(runestoneApiResultCode.getResultSuccess(), null);
            k.m(runestoneApiResultCode, "targetCode");
            this.data = responsedata;
            this.targetCode = runestoneApiResultCode;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static /* synthetic */ SUCCESS copy$default(SUCCESS success, Object obj, RunestoneApiResultCode runestoneApiResultCode, int i6, Object obj2) {
            if ((i6 & 1) != 0) {
                obj = success.data;
            }
            if ((i6 & 2) != 0) {
                runestoneApiResultCode = success.targetCode;
            }
            return success.copy(obj, runestoneApiResultCode);
        }

        public final ResponseData component1() {
            return this.data;
        }

        public final RunestoneApiResultCode<ResultCode> component2$sdk_release() {
            return this.targetCode;
        }

        public final SUCCESS<ResponseData, ResultCode> copy(ResponseData responsedata, RunestoneApiResultCode<ResultCode> runestoneApiResultCode) {
            k.m(runestoneApiResultCode, "targetCode");
            return new SUCCESS<>(responsedata, runestoneApiResultCode);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof SUCCESS)) {
                return false;
            }
            SUCCESS success = (SUCCESS) obj;
            return k.d(this.data, success.data) && k.d(this.targetCode, success.targetCode);
        }

        public final ResponseData getData() {
            return this.data;
        }

        public final RunestoneApiResultCode<ResultCode> getTargetCode$sdk_release() {
            return this.targetCode;
        }

        public int hashCode() {
            ResponseData responsedata = this.data;
            return this.targetCode.hashCode() + ((responsedata == null ? 0 : responsedata.hashCode()) * 31);
        }

        public String toString() {
            return "SUCCESS : " + this.data;
        }
    }

    public /* synthetic */ ApiResult(Object obj, f fVar) {
        this(obj);
    }

    public ResultCode getCode() {
        return this.code;
    }

    public final SUCCESS<ResponseData, ResultCode> toSuccess() {
        return (SUCCESS) this;
    }

    public final <T> ApiResult<T, ResultCode> transform$sdk_release(c cVar) {
        k.m(cVar, "transformer");
        if (!(this instanceof SUCCESS)) {
            return new ERROR(getCode());
        }
        SUCCESS success = (SUCCESS) this;
        return new SUCCESS(cVar.invoke(success.getData()), success.getTargetCode$sdk_release());
    }

    private ApiResult(ResultCode resultcode) {
        this.code = resultcode;
    }
}
