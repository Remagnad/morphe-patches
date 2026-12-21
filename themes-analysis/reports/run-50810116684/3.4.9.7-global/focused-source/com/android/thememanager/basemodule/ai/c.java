package com.android.thememanager.basemodule.ai;

import com.android.thememanager.basemodule.ai.db.AIWallpaperBean;
import com.android.thememanager.basemodule.ai.model.AIAcquireModel;
import com.android.thememanager.basemodule.ai.model.AIAcquireModel.AiAcquireBean;
import com.android.thememanager.basemodule.ai.model.AIGenerateModel;
import com.android.thememanager.basemodule.ai.model.AIGenerateModel.AiGenerateBean;
import com.android.thememanager.basemodule.utils.f0;
import com.miui.miapm.block.core.MethodRecorder;
import java.io.File;
import kotlin.collections.CollectionsKt;
import kotlin.io.FilesKt;
import kotlin.jvm.internal.Intrinsics;
import mg.l;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes7.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @l
    public static final c f58069a = new c();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final boolean f58070b = false;

    private c() {
    }

    @l
    public final String a(@l AIWallpaperBean bean) {
        MethodRecorder.i(727);
        Intrinsics.checkNotNullParameter(bean, "bean");
        File file = new File(com.android.thememanager.basemodule.resource.constants.b.Y + f0.g(bean.localIdentify) + com.google.firebase.sessions.settings.c.f109305i);
        if (!file.exists()) {
            file.mkdirs();
        }
        File file2 = new File(file, "rearscreen");
        if (!file2.exists()) {
            FilesKt.writeText$default(file2, "mock rearscreen file", null, 2, null);
        }
        String absolutePath = file2.getAbsolutePath();
        Intrinsics.checkNotNullExpressionValue(absolutePath, "getAbsolutePath(...)");
        MethodRecorder.o(727);
        return absolutePath;
    }

    @l
    public final AIAcquireModel b() {
        MethodRecorder.i(726);
        AIAcquireModel aIAcquireModel = new AIAcquireModel();
        aIAcquireModel.setSuccess(true);
        AIAcquireModel.AiAcquireBean aiAcquireBean = aIAcquireModel.new AiAcquireBean();
        aiAcquireBean.setTaskStatus(2);
        aiAcquireBean.setContentStatus(2);
        aiAcquireBean.setGeneratedContentType(5);
        aiAcquireBean.setGeneratedData("");
        aiAcquireBean.mtzUrl = bb.b.f48581j;
        aIAcquireModel.data = CollectionsKt.arrayListOf(aiAcquireBean);
        MethodRecorder.o(726);
        return aIAcquireModel;
    }

    @l
    public final AIGenerateModel c() {
        MethodRecorder.i(725);
        AIGenerateModel aIGenerateModel = new AIGenerateModel();
        aIGenerateModel.setSuccess(true);
        AIGenerateModel.AiGenerateBean aiGenerateBean = aIGenerateModel.new AiGenerateBean();
        aiGenerateBean.setSuccess(true);
        aiGenerateBean.setMsg("mock generate success");
        aIGenerateModel.data = CollectionsKt.arrayListOf(aiGenerateBean);
        MethodRecorder.o(725);
        return aIGenerateModel;
    }
}
