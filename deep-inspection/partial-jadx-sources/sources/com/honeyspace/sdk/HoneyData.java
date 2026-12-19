package com.honeyspace.sdk;

import android.os.Bundle;
import com.honeyspace.sdk.source.entity.AppItem;
import gi.k;
import java.util.List;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class HoneyData {
    private Bundle bundleData;
    private final List<Object> data;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6254id;
    private Bundle savedState;

    public HoneyData() {
        this(0, null, null, null, 15, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ HoneyData copy$default(HoneyData honeyData, int i6, List list, Bundle bundle, Bundle bundle2, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = honeyData.f6254id;
        }
        if ((i10 & 2) != 0) {
            list = honeyData.data;
        }
        if ((i10 & 4) != 0) {
            bundle = honeyData.bundleData;
        }
        if ((i10 & 8) != 0) {
            bundle2 = honeyData.savedState;
        }
        return honeyData.copy(i6, list, bundle, bundle2);
    }

    public final int component1() {
        return this.f6254id;
    }

    public final List<Object> component2() {
        return this.data;
    }

    public final Bundle component3() {
        return this.bundleData;
    }

    public final Bundle component4() {
        return this.savedState;
    }

    public final HoneyData copy(int i6, List<? extends Object> list, Bundle bundle, Bundle bundle2) {
        return new HoneyData(i6, list, bundle, bundle2);
    }

    public boolean equals(Object obj) {
        List<Object> list = this.data;
        Integer numValueOf = list != null ? Integer.valueOf(list.size()) : null;
        k.j(numValueOf);
        if (numValueOf.intValue() > 0) {
            k.k(obj, "null cannot be cast to non-null type com.honeyspace.sdk.HoneyData");
            HoneyData honeyData = (HoneyData) obj;
            List<Object> list2 = honeyData.data;
            Integer numValueOf2 = list2 != null ? Integer.valueOf(list2.size()) : null;
            k.j(numValueOf2);
            if (numValueOf2.intValue() > 0) {
                Object obj2 = this.data.get(0);
                List<Object> list3 = honeyData.data;
                Object obj3 = list3 != null ? list3.get(0) : null;
                if ((obj2 instanceof AppItem) && (obj3 instanceof AppItem)) {
                    return k.d(((AppItem) obj2).getComponent().getComponentName(), ((AppItem) obj3).getComponent().getComponentName());
                }
            }
        }
        return super.equals(obj);
    }

    public final Bundle getBundleData() {
        return this.bundleData;
    }

    public final List<Object> getData() {
        return this.data;
    }

    public final int getId() {
        return this.f6254id;
    }

    public final Bundle getSavedState() {
        return this.savedState;
    }

    public int hashCode() {
        int iHashCode = Integer.hashCode(this.f6254id) * 31;
        List<Object> list = this.data;
        int iHashCode2 = (iHashCode + (list == null ? 0 : list.hashCode())) * 31;
        Bundle bundle = this.bundleData;
        int iHashCode3 = (iHashCode2 + (bundle == null ? 0 : bundle.hashCode())) * 31;
        Bundle bundle2 = this.savedState;
        return iHashCode3 + (bundle2 != null ? bundle2.hashCode() : 0);
    }

    public final void setBundleData(Bundle bundle) {
        this.bundleData = bundle;
    }

    public final void setSavedState(Bundle bundle) {
        this.savedState = bundle;
    }

    public String toString() {
        return "HoneyData(id=" + this.f6254id + ", data=" + this.data + ", bundleData=" + this.bundleData + ", savedState=" + this.savedState + ")";
    }

    public HoneyData(int i6, List<? extends Object> list, Bundle bundle, Bundle bundle2) {
        this.f6254id = i6;
        this.data = list;
        this.bundleData = bundle;
        this.savedState = bundle2;
    }

    public /* synthetic */ HoneyData(int i6, List list, Bundle bundle, Bundle bundle2, int i10, f fVar) {
        this((i10 & 1) != 0 ? 0 : i6, (i10 & 2) != 0 ? null : list, (i10 & 4) != 0 ? null : bundle, (i10 & 8) != 0 ? null : bundle2);
    }
}
