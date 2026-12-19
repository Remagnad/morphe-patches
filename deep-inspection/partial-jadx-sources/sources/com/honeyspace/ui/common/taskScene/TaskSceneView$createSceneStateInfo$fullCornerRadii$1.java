package com.honeyspace.ui.common.taskScene;

import java.util.List;
import kotlin.jvm.internal.k;
import mm.f;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class TaskSceneView$createSceneStateInfo$fullCornerRadii$1 extends k implements a {
    final /* synthetic */ f $mwRadius;
    final /* synthetic */ SceneType $sceneType;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public TaskSceneView$createSceneStateInfo$fullCornerRadii$1(SceneType sceneType, f fVar) {
        super(0);
        this.$sceneType = sceneType;
        this.$mwRadius = fVar;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final List<float[]> mo181invoke() {
        return this.$sceneType.getFullCornerRadii(((Number) this.$mwRadius.f17966e).floatValue(), ((Number) this.$mwRadius.f17967h).floatValue());
    }
}
