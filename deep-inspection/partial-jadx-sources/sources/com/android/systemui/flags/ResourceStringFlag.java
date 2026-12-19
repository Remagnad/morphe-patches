package com.android.systemui.flags;

import com.honeyspace.ui.common.parser.a;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ResourceStringFlag implements ResourceFlag<String> {

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f4856id;
    private final String name;
    private final String namespace;
    private final int resourceId;
    private final boolean teamfood;

    public ResourceStringFlag(int i6, String str, String str2, int i10, boolean z2) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        this.f4856id = i6;
        this.name = str;
        this.namespace = str2;
        this.resourceId = i10;
        this.teamfood = z2;
    }

    public static /* synthetic */ ResourceStringFlag copy$default(ResourceStringFlag resourceStringFlag, int i6, String str, String str2, int i10, boolean z2, int i11, Object obj) {
        if ((i11 & 1) != 0) {
            i6 = resourceStringFlag.getId();
        }
        if ((i11 & 2) != 0) {
            str = resourceStringFlag.getName();
        }
        String str3 = str;
        if ((i11 & 4) != 0) {
            str2 = resourceStringFlag.getNamespace();
        }
        String str4 = str2;
        if ((i11 & 8) != 0) {
            i10 = resourceStringFlag.getResourceId();
        }
        int i12 = i10;
        if ((i11 & 16) != 0) {
            z2 = resourceStringFlag.getTeamfood();
        }
        return resourceStringFlag.copy(i6, str3, str4, i12, z2);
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

    public final ResourceStringFlag copy(int i6, String str, String str2, int i10, boolean z2) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        return new ResourceStringFlag(i6, str, str2, i10, z2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ResourceStringFlag)) {
            return false;
        }
        ResourceStringFlag resourceStringFlag = (ResourceStringFlag) obj;
        return getId() == resourceStringFlag.getId() && k.d(getName(), resourceStringFlag.getName()) && k.d(getNamespace(), resourceStringFlag.getNamespace()) && getResourceId() == resourceStringFlag.getResourceId() && getTeamfood() == resourceStringFlag.getTeamfood();
    }

    @Override // com.android.systemui.flags.Flag
    public int getId() {
        return this.f4856id;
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
        StringBuilder sbL = e.l("ResourceStringFlag(id=", id2, ", name=", name, ", namespace=");
        a.x(sbL, namespace, ", resourceId=", resourceId, ", teamfood=");
        return a.n(sbL, teamfood, ")");
    }

    public /* synthetic */ ResourceStringFlag(int i6, String str, String str2, int i10, boolean z2, int i11, f fVar) {
        this(i6, str, str2, i10, (i11 & 16) != 0 ? false : z2);
    }
}
