package com.android.systemui.flags;

import com.honeyspace.ui.common.parser.a;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ResourceBooleanFlag implements ResourceFlag<Boolean> {

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f4853id;
    private final String name;
    private final String namespace;
    private final int resourceId;
    private final boolean teamfood;

    public ResourceBooleanFlag(int i6, String str, String str2, int i10, boolean z2) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        this.f4853id = i6;
        this.name = str;
        this.namespace = str2;
        this.resourceId = i10;
        this.teamfood = z2;
    }

    public static /* synthetic */ ResourceBooleanFlag copy$default(ResourceBooleanFlag resourceBooleanFlag, int i6, String str, String str2, int i10, boolean z2, int i11, Object obj) {
        if ((i11 & 1) != 0) {
            i6 = resourceBooleanFlag.getId();
        }
        if ((i11 & 2) != 0) {
            str = resourceBooleanFlag.getName();
        }
        String str3 = str;
        if ((i11 & 4) != 0) {
            str2 = resourceBooleanFlag.getNamespace();
        }
        String str4 = str2;
        if ((i11 & 8) != 0) {
            i10 = resourceBooleanFlag.getResourceId();
        }
        int i12 = i10;
        if ((i11 & 16) != 0) {
            z2 = resourceBooleanFlag.getTeamfood();
        }
        return resourceBooleanFlag.copy(i6, str3, str4, i12, z2);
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

    public final int component4() {
        return getResourceId();
    }

    public final boolean component5() {
        return getTeamfood();
    }

    public final ResourceBooleanFlag copy(int i6, String str, String str2, int i10, boolean z2) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        return new ResourceBooleanFlag(i6, str, str2, i10, z2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ResourceBooleanFlag)) {
            return false;
        }
        ResourceBooleanFlag resourceBooleanFlag = (ResourceBooleanFlag) obj;
        return getId() == resourceBooleanFlag.getId() && k.d(getName(), resourceBooleanFlag.getName()) && k.d(getNamespace(), resourceBooleanFlag.getNamespace()) && getResourceId() == resourceBooleanFlag.getResourceId() && getTeamfood() == resourceBooleanFlag.getTeamfood();
    }

    @Override // com.android.systemui.flags.Flag
    public int getId() {
        return this.f4853id;
    }

    @Override // com.android.systemui.flags.Flag
    public String getName() {
        return this.name;
    }

    @Override // com.android.systemui.flags.Flag
    public String getNamespace() {
        return this.namespace;
    }

    @Override // com.android.systemui.flags.ResourceFlag
    public int getResourceId() {
        return this.resourceId;
    }

    @Override // com.android.systemui.flags.Flag
    public boolean getTeamfood() {
        return this.teamfood;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v8, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    /* JADX WARN: Type inference failed for: r2v4 */
    public int hashCode() {
        int iHashCode = (Integer.hashCode(getResourceId()) + ((getNamespace().hashCode() + ((getName().hashCode() + (Integer.hashCode(getId()) * 31)) * 31)) * 31)) * 31;
        boolean teamfood = getTeamfood();
        ?? r10 = teamfood;
        if (teamfood) {
            r10 = 1;
        }
        return iHashCode + r10;
    }

    public String toString() {
        int id2 = getId();
        String name = getName();
        String namespace = getNamespace();
        int resourceId = getResourceId();
        boolean teamfood = getTeamfood();
        StringBuilder sbL = e.l("ResourceBooleanFlag(id=", id2, ", name=", name, ", namespace=");
        a.x(sbL, namespace, ", resourceId=", resourceId, ", teamfood=");
        return a.n(sbL, teamfood, ")");
    }

    public /* synthetic */ ResourceBooleanFlag(int i6, String str, String str2, int i10, boolean z2, int i11, f fVar) {
        this(i6, str, str2, i10, (i11 & 16) != 0 ? false : z2);
    }
}
