package com.samsung.android.rubin.sdk.module.fence.model;

import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class ContextFenceStatus {
    public static final Companion Companion = new Companion(null);
    private final long expirationTime;
    private final String key;
    private final int status;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final ContextFenceStatus fromOriginalModel(com.samsung.android.rubin.fence.model.ContextFenceStatus contextFenceStatus) {
            k.m(contextFenceStatus, OdmProviderContract.PATH_ODM_MODEL);
            return new ContextFenceStatus(contextFenceStatus.getKey(), contextFenceStatus.getStatus(), contextFenceStatus.getExpirationTime());
        }
    }

    public ContextFenceStatus(String str, int i6, long j10) {
        k.m(str, "key");
        this.key = str;
        this.status = i6;
        this.expirationTime = j10;
    }

    public static /* synthetic */ ContextFenceStatus copy$default(ContextFenceStatus contextFenceStatus, String str, int i6, long j10, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = contextFenceStatus.key;
        }
        if ((i10 & 2) != 0) {
            i6 = contextFenceStatus.status;
        }
        if ((i10 & 4) != 0) {
            j10 = contextFenceStatus.expirationTime;
        }
        return contextFenceStatus.copy(str, i6, j10);
    }

    public final String component1() {
        return this.key;
    }

    public final int component2() {
        return this.status;
    }

    public final long component3() {
        return this.expirationTime;
    }

    public final ContextFenceStatus copy(String str, int i6, long j10) {
        k.m(str, "key");
        return new ContextFenceStatus(str, i6, j10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ContextFenceStatus)) {
            return false;
        }
        ContextFenceStatus contextFenceStatus = (ContextFenceStatus) obj;
        return k.d(this.key, contextFenceStatus.key) && this.status == contextFenceStatus.status && this.expirationTime == contextFenceStatus.expirationTime;
    }

    public final long getExpirationTime() {
        return this.expirationTime;
    }

    public final String getKey() {
        return this.key;
    }

    public final int getStatus() {
        return this.status;
    }

    public int hashCode() {
        return Long.hashCode(this.expirationTime) + e.e(this.status, this.key.hashCode() * 31, 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("ContextFenceStatus(key=");
        sb2.append(this.key);
        sb2.append(", status=");
        sb2.append(this.status);
        sb2.append(", expirationTime=");
        return e.j(sb2, this.expirationTime, ')');
    }
}
