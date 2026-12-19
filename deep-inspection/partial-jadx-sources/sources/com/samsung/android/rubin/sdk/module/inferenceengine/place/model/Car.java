package com.samsung.android.rubin.sdk.module.inferenceengine.place.model;

import android.support.v4.media.e;
import com.android.systemui.flags.FlagManager;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.IntToBooleanMapper;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class Car {

    @ContractKey(key = "address")
    private final String address;

    @ContractKey(key = "alias")
    private final String alias;

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "is_confident")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isConfident;

    @ContractKey(key = FlagManager.EXTRA_NAME)
    private final String name;

    public Car() {
        this(null, null, null, 0.0f, false, 31, null);
    }

    public static /* synthetic */ Car copy$default(Car car, String str, String str2, String str3, float f10, boolean z2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = car.name;
        }
        if ((i6 & 2) != 0) {
            str2 = car.alias;
        }
        String str4 = str2;
        if ((i6 & 4) != 0) {
            str3 = car.address;
        }
        String str5 = str3;
        if ((i6 & 8) != 0) {
            f10 = car.confidence;
        }
        float f11 = f10;
        if ((i6 & 16) != 0) {
            z2 = car.isConfident;
        }
        return car.copy(str, str4, str5, f11, z2);
    }

    public final String component1() {
        return this.name;
    }

    public final String component2() {
        return this.alias;
    }

    public final String component3() {
        return this.address;
    }

    public final float component4() {
        return this.confidence;
    }

    public final boolean component5() {
        return this.isConfident;
    }

    public final Car copy(String str, String str2, String str3, float f10, boolean z2) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "alias");
        k.m(str3, "address");
        return new Car(str, str2, str3, f10, z2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof Car)) {
            return false;
        }
        Car car = (Car) obj;
        return k.d(this.name, car.name) && k.d(this.alias, car.alias) && k.d(this.address, car.address) && Float.compare(this.confidence, car.confidence) == 0 && this.isConfident == car.isConfident;
    }

    public final String getAddress() {
        return this.address;
    }

    public final String getAlias() {
        return this.alias;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final String getName() {
        return this.name;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v6, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2, types: [int] */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v4 */
    public int hashCode() {
        int iG = e.g(this.confidence, i4.e.f(this.address, i4.e.f(this.alias, this.name.hashCode() * 31, 31), 31), 31);
        boolean z2 = this.isConfident;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return iG + r10;
    }

    public final boolean isConfident() {
        return this.isConfident;
    }

    public String toString() {
        return "Car(name=" + this.name + ", alias=" + this.alias + ", address=" + this.address + ", confidence=" + this.confidence + ", isConfident=" + this.isConfident + ')';
    }

    public Car(String str, String str2, String str3, float f10, boolean z2) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "alias");
        k.m(str3, "address");
        this.name = str;
        this.alias = str2;
        this.address = str3;
        this.confidence = f10;
        this.isConfident = z2;
    }

    public /* synthetic */ Car(String str, String str2, String str3, float f10, boolean z2, int i6, f fVar) {
        this((i6 & 1) != 0 ? "UNKNOWN" : str, (i6 & 2) != 0 ? "UNKNOWN" : str2, (i6 & 4) != 0 ? "UNKNOWN" : str3, (i6 & 8) != 0 ? -1.0f : f10, (i6 & 16) != 0 ? false : z2);
    }
}
