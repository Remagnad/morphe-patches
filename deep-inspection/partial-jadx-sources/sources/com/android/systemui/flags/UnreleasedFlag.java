package com.android.systemui.flags;

import com.honeyspace.ui.common.parser.a;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class UnreleasedFlag extends BooleanFlag {

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f4859id;
    private final String name;
    private final String namespace;
    private final boolean overridden;
    private final boolean teamfood;

    public /* synthetic */ UnreleasedFlag(int i6, String str, String str2, boolean z2, boolean z3, int i10, f fVar) {
        this(i6, str, str2, (i10 & 8) != 0 ? false : z2, (i10 & 16) != 0 ? false : z3);
    }

    public static /* synthetic */ UnreleasedFlag copy$default(UnreleasedFlag unreleasedFlag, int i6, String str, String str2, boolean z2, boolean z3, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            i6 = unreleasedFlag.getId();
        }
        if ((i10 & 2) != 0) {
            str = unreleasedFlag.getName();
        }
        String str3 = str;
        if ((i10 & 4) != 0) {
            str2 = unreleasedFlag.getNamespace();
        }
        String str4 = str2;
        if ((i10 & 8) != 0) {
            z2 = unreleasedFlag.getTeamfood();
        }
        boolean z9 = z2;
        if ((i10 & 16) != 0) {
            z3 = unreleasedFlag.getOverridden();
        }
        return unreleasedFlag.copy(i6, str3, str4, z9, z3);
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
        return getTeamfood();
    }

    public final boolean component5() {
        return getOverridden();
    }

    public final UnreleasedFlag copy(int i6, String str, String str2, boolean z2, boolean z3) {
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        return new UnreleasedFlag(i6, str, str2, z2, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof UnreleasedFlag)) {
            return false;
        }
        UnreleasedFlag unreleasedFlag = (UnreleasedFlag) obj;
        return getId() == unreleasedFlag.getId() && k.d(getName(), unreleasedFlag.getName()) && k.d(getNamespace(), unreleasedFlag.getNamespace()) && getTeamfood() == unreleasedFlag.getTeamfood() && getOverridden() == unreleasedFlag.getOverridden();
    }

    @Override // com.android.systemui.flags.BooleanFlag, com.android.systemui.flags.Flag
    public int getId() {
        return this.f4859id;
    }

    @Override // com.android.systemui.flags.BooleanFlag, com.android.systemui.flags.Flag
    public String getName() {
        return this.name;
    }

    @Override // com.android.systemui.flags.BooleanFlag, com.android.systemui.flags.Flag
    public String getNamespace() {
        return this.namespace;
    }

    @Override // com.android.systemui.flags.BooleanFlag, com.android.systemui.flags.ParcelableFlag
    public boolean getOverridden() {
        return this.overridden;
    }

    @Override // com.android.systemui.flags.BooleanFlag, com.android.systemui.flags.Flag
    public boolean getTeamfood() {
        return this.teamfood;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v7, types: [int] */
    /* JADX WARN: Type inference failed for: r0v9, types: [int] */
    /* JADX WARN: Type inference failed for: r1v5, types: [int] */
    /* JADX WARN: Type inference failed for: r1v6 */
    /* JADX WARN: Type inference failed for: r1v7 */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2 */
    public int hashCode() {
        int iHashCode = (getNamespace().hashCode() + ((getName().hashCode() + (Integer.hashCode(getId()) * 31)) * 31)) * 31;
        boolean teamfood = getTeamfood();
        ?? r10 = teamfood;
        if (teamfood) {
            r10 = 1;
        }
        int i6 = (iHashCode + r10) * 31;
        boolean overridden = getOverridden();
        return i6 + (overridden ? 1 : overridden);
    }

    public String toString() {
        int id2 = getId();
        String name = getName();
        String namespace = getNamespace();
        boolean teamfood = getTeamfood();
        boolean overridden = getOverridden();
        StringBuilder sbL = e.l("UnreleasedFlag(id=", id2, ", name=", name, ", namespace=");
        sbL.append(namespace);
        sbL.append(", teamfood=");
        sbL.append(teamfood);
        sbL.append(", overridden=");
        return a.n(sbL, overridden, ")");
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public UnreleasedFlag(int i6, String str, String str2, boolean z2, boolean z3) {
        super(i6, str, str2, false, z2, z3);
        k.m(str, FlagManager.EXTRA_NAME);
        k.m(str2, "namespace");
        this.f4859id = i6;
        this.name = str;
        this.namespace = str2;
        this.teamfood = z2;
        this.overridden = z3;
    }
}
