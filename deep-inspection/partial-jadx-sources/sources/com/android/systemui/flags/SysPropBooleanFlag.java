package com.android.systemui.flags;

import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class SysPropBooleanFlag implements SysPropFlag<Boolean> {

    /* JADX INFO: renamed from: default, reason: not valid java name */
    private final boolean f8default;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f4858id;
    private final String name;
    private final String namespace;
    private final boolean teamfood;

    public SysPropBooleanFlag(int i6, String str, String str2, boolean z2) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        this.f4858id = i6;
        this.name = str;
        this.namespace = str2;
        this.f8default = z2;
    }

    public static /* synthetic */ SysPropBooleanFlag copy$default(SysPropBooleanFlag sysPropBooleanFlag, int i6, String str, String str2, boolean z2, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = sysPropBooleanFlag.getId();
        }
        if ((i10 & 2) != 0) {
            str = sysPropBooleanFlag.getName();
        }
        if ((i10 & 4) != 0) {
            str2 = sysPropBooleanFlag.getNamespace();
        }
        if ((i10 & 8) != 0) {
            z2 = sysPropBooleanFlag.getDefault().booleanValue();
        }
        return sysPropBooleanFlag.copy(i6, str, str2, z2);
    }

    public final int component1() {
        return getId();
    }

    public final String component2() {
        return getName();
    }

    public final String component3() {
        return getNamespace();
    }

    public final boolean component4() {
        return getDefault().booleanValue();
    }

    public final SysPropBooleanFlag copy(int i6, String str, String str2, boolean z2) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        return new SysPropBooleanFlag(i6, str, str2, z2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof SysPropBooleanFlag)) {
            return false;
        }
        SysPropBooleanFlag sysPropBooleanFlag = (SysPropBooleanFlag) obj;
        return getId() == sysPropBooleanFlag.getId() && k.d(getName(), sysPropBooleanFlag.getName()) && k.d(getNamespace(), sysPropBooleanFlag.getNamespace()) && getDefault().booleanValue() == sysPropBooleanFlag.getDefault().booleanValue();
    }

    @Override // com.android.systemui.flags.Flag
    public int getId() {
        return this.f4858id;
    }

    @Override // com.android.systemui.flags.Flag
    public String getName() {
        return this.name;
    }

    @Override // com.android.systemui.flags.Flag
    public String getNamespace() {
        return this.namespace;
    }

    @Override // com.android.systemui.flags.Flag
    public boolean getTeamfood() {
        return this.teamfood;
    }

    public int hashCode() {
        return getDefault().hashCode() + ((getNamespace().hashCode() + ((getName().hashCode() + (Integer.hashCode(getId()) * 31)) * 31)) * 31);
    }

    public String toString() {
        int id2 = getId();
        String name = getName();
        String namespace = getNamespace();
        Boolean bool = getDefault();
        StringBuilder sbL = e.l("SysPropBooleanFlag(id=", id2, ", name=", name, ", namespace=");
        sbL.append(namespace);
        sbL.append(", default=");
        sbL.append(bool);
        sbL.append(")");
        return sbL.toString();
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.android.systemui.flags.SysPropFlag
    public Boolean getDefault() {
        return Boolean.valueOf(this.f8default);
    }

    public /* synthetic */ SysPropBooleanFlag(int i6, String str, String str2, boolean z2, int i10, f fVar) {
        this(i6, str, str2, (i10 & 8) != 0 ? false : z2);
    }
}
