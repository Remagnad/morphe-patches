package com.honeyspace.sdk.source.entity;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.source.action.FolderPreClickListener;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import i4.e;
import java.util.LinkedHashSet;
import java.util.Set;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class FolderOption {
    public static final int CONTAINER_APPLIST = 1;
    public static final int CONTAINER_DEX_DOCKED = 7;
    public static final int CONTAINER_EDGE = 6;
    public static final int CONTAINER_HOTSEAT = 2;
    public static final int CONTAINER_INVALID = -1;
    public static final int CONTAINER_OVERLAY_APPS = 3;
    public static final int CONTAINER_OVERLAY_APPS_EDGE = 4;
    public static final int CONTAINER_TASKBAR = 5;
    public static final int CONTAINER_WORKSPACE = 0;
    public static final Companion Companion = new Companion(null);
    private final int attachedContainer;
    private final boolean createForWallpaperPreview;
    private final boolean createInBackgroundThread;
    private final Set<String> dirtyPackage;
    private final FolderItem item;
    private final FolderPreClickListener preClickListener;
    private final HoneyState state;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    public FolderOption(FolderItem folderItem, HoneyState honeyState, FolderPreClickListener folderPreClickListener, int i6, Set<String> set, boolean z2, boolean z3) {
        k.m(folderItem, ParserConstants.TAG_ITEM);
        k.m(honeyState, "state");
        k.m(folderPreClickListener, "preClickListener");
        k.m(set, "dirtyPackage");
        this.item = folderItem;
        this.state = honeyState;
        this.preClickListener = folderPreClickListener;
        this.attachedContainer = i6;
        this.dirtyPackage = set;
        this.createInBackgroundThread = z2;
        this.createForWallpaperPreview = z3;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ FolderOption copy$default(FolderOption folderOption, FolderItem folderItem, HoneyState honeyState, FolderPreClickListener folderPreClickListener, int i6, Set set, boolean z2, boolean z3, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            folderItem = folderOption.item;
        }
        if ((i10 & 2) != 0) {
            honeyState = folderOption.state;
        }
        HoneyState honeyState2 = honeyState;
        if ((i10 & 4) != 0) {
            folderPreClickListener = folderOption.preClickListener;
        }
        FolderPreClickListener folderPreClickListener2 = folderPreClickListener;
        if ((i10 & 8) != 0) {
            i6 = folderOption.attachedContainer;
        }
        int i11 = i6;
        if ((i10 & 16) != 0) {
            set = folderOption.dirtyPackage;
        }
        Set set2 = set;
        if ((i10 & 32) != 0) {
            z2 = folderOption.createInBackgroundThread;
        }
        boolean z9 = z2;
        if ((i10 & 64) != 0) {
            z3 = folderOption.createForWallpaperPreview;
        }
        return folderOption.copy(folderItem, honeyState2, folderPreClickListener2, i11, set2, z9, z3);
    }

    public final FolderItem component1() {
        return this.item;
    }

    public final HoneyState component2() {
        return this.state;
    }

    public final FolderPreClickListener component3() {
        return this.preClickListener;
    }

    public final int component4() {
        return this.attachedContainer;
    }

    public final Set<String> component5() {
        return this.dirtyPackage;
    }

    public final boolean component6() {
        return this.createInBackgroundThread;
    }

    public final boolean component7() {
        return this.createForWallpaperPreview;
    }

    public final FolderOption copy(FolderItem folderItem, HoneyState honeyState, FolderPreClickListener folderPreClickListener, int i6, Set<String> set, boolean z2, boolean z3) {
        k.m(folderItem, ParserConstants.TAG_ITEM);
        k.m(honeyState, "state");
        k.m(folderPreClickListener, "preClickListener");
        k.m(set, "dirtyPackage");
        return new FolderOption(folderItem, honeyState, folderPreClickListener, i6, set, z2, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof FolderOption)) {
            return false;
        }
        FolderOption folderOption = (FolderOption) obj;
        return k.d(this.item, folderOption.item) && k.d(this.state, folderOption.state) && k.d(this.preClickListener, folderOption.preClickListener) && this.attachedContainer == folderOption.attachedContainer && k.d(this.dirtyPackage, folderOption.dirtyPackage) && this.createInBackgroundThread == folderOption.createInBackgroundThread && this.createForWallpaperPreview == folderOption.createForWallpaperPreview;
    }

    public final int getAttachedContainer() {
        return this.attachedContainer;
    }

    public final boolean getCreateForWallpaperPreview() {
        return this.createForWallpaperPreview;
    }

    public final boolean getCreateInBackgroundThread() {
        return this.createInBackgroundThread;
    }

    public final Set<String> getDirtyPackage() {
        return this.dirtyPackage;
    }

    public final FolderItem getItem() {
        return this.item;
    }

    public final FolderPreClickListener getPreClickListener() {
        return this.preClickListener;
    }

    public final HoneyState getState() {
        return this.state;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10 */
    /* JADX WARN: Type inference failed for: r0v11 */
    /* JADX WARN: Type inference failed for: r0v9, types: [int] */
    /* JADX WARN: Type inference failed for: r1v11, types: [int] */
    /* JADX WARN: Type inference failed for: r1v9, types: [int] */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v3 */
    public int hashCode() {
        int iHashCode = (this.dirtyPackage.hashCode() + e.e(this.attachedContainer, (this.preClickListener.hashCode() + ((this.state.hashCode() + (this.item.hashCode() * 31)) * 31)) * 31, 31)) * 31;
        boolean z2 = this.createInBackgroundThread;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iHashCode + r10) * 31;
        boolean z3 = this.createForWallpaperPreview;
        return i6 + (z3 ? 1 : z3);
    }

    public String toString() {
        FolderItem folderItem = this.item;
        HoneyState honeyState = this.state;
        FolderPreClickListener folderPreClickListener = this.preClickListener;
        int i6 = this.attachedContainer;
        Set<String> set = this.dirtyPackage;
        boolean z2 = this.createInBackgroundThread;
        boolean z3 = this.createForWallpaperPreview;
        StringBuilder sb2 = new StringBuilder("FolderOption(item=");
        sb2.append(folderItem);
        sb2.append(", state=");
        sb2.append(honeyState);
        sb2.append(", preClickListener=");
        sb2.append(folderPreClickListener);
        sb2.append(", attachedContainer=");
        sb2.append(i6);
        sb2.append(", dirtyPackage=");
        sb2.append(set);
        sb2.append(", createInBackgroundThread=");
        sb2.append(z2);
        sb2.append(", createForWallpaperPreview=");
        return a.n(sb2, z3, ")");
    }

    public /* synthetic */ FolderOption(FolderItem folderItem, HoneyState honeyState, FolderPreClickListener folderPreClickListener, int i6, Set set, boolean z2, boolean z3, int i10, f fVar) {
        this(folderItem, honeyState, folderPreClickListener, i6, (i10 & 16) != 0 ? new LinkedHashSet() : set, (i10 & 32) != 0 ? false : z2, (i10 & 64) != 0 ? false : z3);
    }
}
