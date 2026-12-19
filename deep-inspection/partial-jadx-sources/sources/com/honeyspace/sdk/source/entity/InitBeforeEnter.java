package com.honeyspace.sdk.source.entity;

import gi.k;
import i4.e;
import java.util.List;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class InitBeforeEnter extends GestureEvent {
    private final boolean fromSettings;
    private final boolean homeIsOnTop;
    private final boolean isEnterFromHomeQuickSwitch;
    private final boolean isToggle;
    private final boolean requestFocus;
    private final List<Object> taskList;

    public /* synthetic */ InitBeforeEnter(boolean z2, List list, boolean z3, boolean z9, boolean z10, boolean z11, int i6, f fVar) {
        this(z2, (i6 & 2) != 0 ? null : list, (i6 & 4) != 0 ? false : z3, (i6 & 8) != 0 ? false : z9, (i6 & 16) != 0 ? false : z10, (i6 & 32) != 0 ? false : z11);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ InitBeforeEnter copy$default(InitBeforeEnter initBeforeEnter, boolean z2, List list, boolean z3, boolean z9, boolean z10, boolean z11, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = initBeforeEnter.requestFocus;
        }
        if ((i6 & 2) != 0) {
            list = initBeforeEnter.taskList;
        }
        List list2 = list;
        if ((i6 & 4) != 0) {
            z3 = initBeforeEnter.homeIsOnTop;
        }
        boolean z12 = z3;
        if ((i6 & 8) != 0) {
            z9 = initBeforeEnter.isEnterFromHomeQuickSwitch;
        }
        boolean z13 = z9;
        if ((i6 & 16) != 0) {
            z10 = initBeforeEnter.isToggle;
        }
        boolean z14 = z10;
        if ((i6 & 32) != 0) {
            z11 = initBeforeEnter.fromSettings;
        }
        return initBeforeEnter.copy(z2, list2, z12, z13, z14, z11);
    }

    public final boolean component1() {
        return this.requestFocus;
    }

    public final List<Object> component2() {
        return this.taskList;
    }

    public final boolean component3() {
        return this.homeIsOnTop;
    }

    public final boolean component4() {
        return this.isEnterFromHomeQuickSwitch;
    }

    public final boolean component5() {
        return this.isToggle;
    }

    public final boolean component6() {
        return this.fromSettings;
    }

    public final InitBeforeEnter copy(boolean z2, List<? extends Object> list, boolean z3, boolean z9, boolean z10, boolean z11) {
        return new InitBeforeEnter(z2, list, z3, z9, z10, z11);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof InitBeforeEnter)) {
            return false;
        }
        InitBeforeEnter initBeforeEnter = (InitBeforeEnter) obj;
        return this.requestFocus == initBeforeEnter.requestFocus && k.d(this.taskList, initBeforeEnter.taskList) && this.homeIsOnTop == initBeforeEnter.homeIsOnTop && this.isEnterFromHomeQuickSwitch == initBeforeEnter.isEnterFromHomeQuickSwitch && this.isToggle == initBeforeEnter.isToggle && this.fromSettings == initBeforeEnter.fromSettings;
    }

    public final boolean getFromSettings() {
        return this.fromSettings;
    }

    public final boolean getHomeIsOnTop() {
        return this.homeIsOnTop;
    }

    public final boolean getRequestFocus() {
        return this.requestFocus;
    }

    public final List<Object> getTaskList() {
        return this.taskList;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [int] */
    /* JADX WARN: Type inference failed for: r0v11, types: [int] */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v13 */
    /* JADX WARN: Type inference failed for: r0v5, types: [int] */
    /* JADX WARN: Type inference failed for: r0v7, types: [int] */
    /* JADX WARN: Type inference failed for: r0v9, types: [int] */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v2 */
    /* JADX WARN: Type inference failed for: r2v10 */
    /* JADX WARN: Type inference failed for: r2v11 */
    /* JADX WARN: Type inference failed for: r2v13 */
    /* JADX WARN: Type inference failed for: r2v14 */
    /* JADX WARN: Type inference failed for: r2v15 */
    /* JADX WARN: Type inference failed for: r2v4, types: [int] */
    /* JADX WARN: Type inference failed for: r2v6, types: [int] */
    /* JADX WARN: Type inference failed for: r2v8, types: [int] */
    /* JADX WARN: Type inference failed for: r2v9 */
    public int hashCode() {
        boolean z2 = this.requestFocus;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = r10 * 31;
        List<Object> list = this.taskList;
        int iHashCode = (i6 + (list == null ? 0 : list.hashCode())) * 31;
        boolean z3 = this.homeIsOnTop;
        ?? r11 = z3;
        if (z3) {
            r11 = 1;
        }
        int i10 = (iHashCode + r11) * 31;
        boolean z9 = this.isEnterFromHomeQuickSwitch;
        ?? r12 = z9;
        if (z9) {
            r12 = 1;
        }
        int i11 = (i10 + r12) * 31;
        boolean z10 = this.isToggle;
        ?? r13 = z10;
        if (z10) {
            r13 = 1;
        }
        int i12 = (i11 + r13) * 31;
        boolean z11 = this.fromSettings;
        return i12 + (z11 ? 1 : z11);
    }

    public final boolean isEnterFromHomeQuickSwitch() {
        return this.isEnterFromHomeQuickSwitch;
    }

    public final boolean isToggle() {
        return this.isToggle;
    }

    public String toString() {
        boolean z2 = this.requestFocus;
        List<Object> list = this.taskList;
        boolean z3 = this.homeIsOnTop;
        boolean z9 = this.isEnterFromHomeQuickSwitch;
        boolean z10 = this.isToggle;
        boolean z11 = this.fromSettings;
        StringBuilder sb2 = new StringBuilder("InitBeforeEnter(requestFocus=");
        sb2.append(z2);
        sb2.append(", taskList=");
        sb2.append(list);
        sb2.append(", homeIsOnTop=");
        e.v(sb2, z3, ", isEnterFromHomeQuickSwitch=", z9, ", isToggle=");
        sb2.append(z10);
        sb2.append(", fromSettings=");
        sb2.append(z11);
        sb2.append(")");
        return sb2.toString();
    }

    public InitBeforeEnter(boolean z2, List<? extends Object> list, boolean z3, boolean z9, boolean z10, boolean z11) {
        super(null);
        this.requestFocus = z2;
        this.taskList = list;
        this.homeIsOnTop = z3;
        this.isEnterFromHomeQuickSwitch = z9;
        this.isToggle = z10;
        this.fromSettings = z11;
    }
}
