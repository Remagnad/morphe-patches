package com.samsung.android.rubin.sdk.module.generalpreference.lr.model;

import com.samsung.android.rubin.sdk.module.odm.OdmProviderContract;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class GeneralLRContent {
    public static final Companion Companion = new Companion(null);
    private final float confidence;
    private final String content;
    private final int isConfident;
    private final long updatedTime;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final GeneralLRContent fromOriginalModel(com.samsung.android.rubin.inferenceengine.contextanalytics.engine.analyzers.general.model.GeneralLRContent generalLRContent) {
            k.m(generalLRContent, OdmProviderContract.PATH_ODM_MODEL);
            return new GeneralLRContent(generalLRContent.getContent(), generalLRContent.getConfidence(), generalLRContent.isConfident(), generalLRContent.getUpdatedTime());
        }
    }

    public GeneralLRContent(String str, float f10, int i6, long j10) {
        k.m(str, "content");
        this.content = str;
        this.confidence = f10;
        this.isConfident = i6;
        this.updatedTime = j10;
    }

    public static /* synthetic */ GeneralLRContent copy$default(GeneralLRContent generalLRContent, String str, float f10, int i6, long j10, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = generalLRContent.content;
        }
        if ((i10 & 2) != 0) {
            f10 = generalLRContent.confidence;
        }
        float f11 = f10;
        if ((i10 & 4) != 0) {
            i6 = generalLRContent.isConfident;
        }
        int i11 = i6;
        if ((i10 & 8) != 0) {
            j10 = generalLRContent.updatedTime;
        }
        return generalLRContent.copy(str, f11, i11, j10);
    }

    public final String component1() {
        return this.content;
    }

    public final float component2() {
        return this.confidence;
    }

    public final int component3() {
        return this.isConfident;
    }

    public final long component4() {
        return this.updatedTime;
    }

    public final GeneralLRContent copy(String str, float f10, int i6, long j10) {
        k.m(str, "content");
        return new GeneralLRContent(str, f10, i6, j10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GeneralLRContent)) {
            return false;
        }
        GeneralLRContent generalLRContent = (GeneralLRContent) obj;
        return k.d(this.content, generalLRContent.content) && Float.compare(this.confidence, generalLRContent.confidence) == 0 && this.isConfident == generalLRContent.isConfident && this.updatedTime == generalLRContent.updatedTime;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final String getContent() {
        return this.content;
    }

    public final long getUpdatedTime() {
        return this.updatedTime;
    }

    public int hashCode() {
        return Long.hashCode(this.updatedTime) + e.e(this.isConfident, android.support.v4.media.e.g(this.confidence, this.content.hashCode() * 31, 31), 31);
    }

    public final int isConfident() {
        return this.isConfident;
    }

    public final com.samsung.android.rubin.inferenceengine.contextanalytics.engine.analyzers.general.model.GeneralLRContent toOriginalModel() {
        return new com.samsung.android.rubin.inferenceengine.contextanalytics.engine.analyzers.general.model.GeneralLRContent(this.content, this.confidence, this.isConfident, this.updatedTime);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("GeneralLRContent(content=");
        sb2.append(this.content);
        sb2.append(", confidence=");
        sb2.append(this.confidence);
        sb2.append(", isConfident=");
        sb2.append(this.isConfident);
        sb2.append(", updatedTime=");
        return e.j(sb2, this.updatedTime, ')');
    }
}
