package com.honeyspace.common.postposition;

import com.honeyspace.common.log.SALogging;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final class PostPositionActionResult {
    private final int targetFolderId;
    private final PostPositionActionType type;

    public PostPositionActionResult(PostPositionActionType postPositionActionType, int i6) {
        k.m(postPositionActionType, SALogging.Constants.Detail.KEY_TYPE);
        this.type = postPositionActionType;
        this.targetFolderId = i6;
    }

    public static /* synthetic */ PostPositionActionResult copy$default(PostPositionActionResult postPositionActionResult, PostPositionActionType postPositionActionType, int i6, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            postPositionActionType = postPositionActionResult.type;
        }
        if ((i10 & 2) != 0) {
            i6 = postPositionActionResult.targetFolderId;
        }
        return postPositionActionResult.copy(postPositionActionType, i6);
    }

    public final PostPositionActionType component1() {
        return this.type;
    }

    public final int component2() {
        return this.targetFolderId;
    }

    public final PostPositionActionResult copy(PostPositionActionType postPositionActionType, int i6) {
        k.m(postPositionActionType, SALogging.Constants.Detail.KEY_TYPE);
        return new PostPositionActionResult(postPositionActionType, i6);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PostPositionActionResult)) {
            return false;
        }
        PostPositionActionResult postPositionActionResult = (PostPositionActionResult) obj;
        return this.type == postPositionActionResult.type && this.targetFolderId == postPositionActionResult.targetFolderId;
    }

    public final int getTargetFolderId() {
        return this.targetFolderId;
    }

    public final PostPositionActionType getType() {
        return this.type;
    }

    public int hashCode() {
        return Integer.hashCode(this.targetFolderId) + (this.type.hashCode() * 31);
    }

    public String toString() {
        return "PostPositionActionResult(type=" + this.type + ", targetFolderId=" + this.targetFolderId + ")";
    }
}
