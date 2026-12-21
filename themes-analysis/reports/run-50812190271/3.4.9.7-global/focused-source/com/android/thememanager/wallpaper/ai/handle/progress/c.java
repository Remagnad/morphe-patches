package com.android.thememanager.wallpaper.ai.handle.progress;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.text.TextUtils;
import com.android.thememanager.R;
import com.android.thememanager.activity.WallpaperDetailActivity;
import com.android.thememanager.basemodule.ai.db.AIWallpaperBean;
import com.android.thememanager.basemodule.resource.model.Resource;
import com.android.thememanager.basemodule.utils.LocaleUtils;
import com.android.thememanager.basemodule.utils.e4;
import com.android.thememanager.basemodule.utils.f0;
import com.android.thememanager.wallpaper.VideoDetailActivity;
import com.android.thememanager.wallpaper.ai.AIWallpaperResumeActivity;
import com.android.thememanager.wallpaper.ai.core.k;
import com.miui.miapm.block.core.MethodRecorder;
import com.rearScreen.RearScreenDetailActivity;
import com.rearScreen.bean.RearScreenDetailExtraBean;
import com.xiaomi.miglobaladsdk.bid.BidConstance;
import java.io.File;
import java.util.HashMap;
import java.util.Map;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.FilesKt;
import kotlin.jvm.JvmStatic;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.SourceDebugExtension;
import kotlin.text.StringsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import mg.l;
import mg.m;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes9.dex */
@com.android.thememanager.basemodule.ai.state.b(maxProgress = 100, state = com.android.thememanager.basemodule.ai.state.a.f58111d, subState = com.android.thememanager.basemodule.ai.state.c.f58143h)
@SourceDebugExtension({"SMAP\nDownloadAIVideoHandle.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DownloadAIVideoHandle.kt\ncom/android/thememanager/wallpaper/ai/handle/progress/DownloadAIVideoHandle\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,330:1\n1#2:331\n1310#3,2:332\n183#4,2:334\n*S KotlinDebug\n*F\n+ 1 DownloadAIVideoHandle.kt\ncom/android/thememanager/wallpaper/ai/handle/progress/DownloadAIVideoHandle\n*L\n156#1:332,2\n158#1:334,2\n*E\n"})
public final class c extends k {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    @l
    public static final a f85500m = new a(null);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    @l
    private static final String f85501n = "DownloadAIVideoHandle";

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    @m
    private final String f85502l;

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public static final class a {
        public /* synthetic */ a(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private final void b(Resource resource, AIWallpaperBean aIWallpaperBean) {
            MethodRecorder.i(18871);
            try {
                String localIdentify = aIWallpaperBean.localIdentify;
                Intrinsics.checkNotNullExpressionValue(localIdentify, "localIdentify");
                if (localIdentify.length() == 0) {
                    MethodRecorder.o(18871);
                    return;
                }
                String str = aIWallpaperBean.mtzLocalUrl;
                if (str == null) {
                    MethodRecorder.o(18871);
                    return;
                }
                File parentFile = new File(str).getParentFile();
                if (parentFile == null) {
                    MethodRecorder.o(18871);
                    return;
                }
                File file = new File(parentFile, "description.xml");
                if (file.exists()) {
                    com.android.thememanager.basemodule.unzip.a aVar = new com.android.thememanager.basemodule.unzip.a(file);
                    Map<String, String> mapN = aVar.n();
                    if (mapN == null) {
                        mapN = new HashMap<>();
                    }
                    Map<String, String> mapD = aVar.d();
                    if (mapD == null) {
                        mapD = new HashMap<>();
                    }
                    if (!mapN.isEmpty()) {
                        resource.getLocalInfo().setTitles(mapN);
                    }
                    if (!mapD.isEmpty()) {
                        resource.getLocalInfo().setDescriptions(mapD);
                    }
                    String strJ = LocaleUtils.j(mapN);
                    if (strJ != null && strJ.length() > 0) {
                        resource.getLocalInfo().setTitle(strJ);
                    }
                    String strJ2 = LocaleUtils.j(mapD);
                    if (strJ2 != null && strJ2.length() > 0) {
                        resource.getLocalInfo().setDescription(strJ2);
                    }
                }
                File file2 = new File(com.android.thememanager.basemodule.resource.constants.b.f59309c0, "aiMrm");
                if (!file2.exists()) {
                    file2.mkdirs();
                }
                File file3 = new File(file2, localIdentify + com.android.thememanager.basemodule.resource.constants.c.kv);
                resource.setMetaPath(file3.getAbsolutePath());
                new n3.f().b(file3, resource);
                f0.b(file3.getAbsolutePath(), 511);
                MethodRecorder.o(18871);
            } catch (Exception unused) {
            }
        }

        @JvmStatic
        @l
        public final Intent a(@l Context context, @l AIWallpaperBean bean) {
            String string;
            MethodRecorder.i(18870);
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(bean, "bean");
            com.android.thememanager.wallpaper.ai.core.b bVar = com.android.thememanager.wallpaper.ai.core.b.f85429a;
            boolean zA = bVar.a(bean.subScene);
            bVar.b(bean.subScene);
            if (zA) {
                string = m3.a.b().getString(R.string.group_photo_title);
            } else {
                string = TextUtils.isEmpty(bean.resourceName) ? m3.a.b().getString(R.string.ai_wallpaper_new) : bean.resourceName;
            }
            Resource resource = new Resource();
            resource.setLocalId(bean.localIdentify);
            resource.getLocalInfo().setTitle(string);
            resource.getLocalInfo().setDescription(zA ? m3.a.b().getString(R.string.group_photo_result_description) : bean.resourceDescription);
            resource.getLocalInfo().setSubResourceType("signature");
            resource.setContentPath(bean.mtzLocalUrl);
            String str = bean.coverPicPath;
            if (str != null && str.length() != 0) {
                resource.setBuildInPreviews(CollectionsKt.mutableListOf(bean.coverPicPath));
            }
            b(resource, bean);
            RearScreenDetailExtraBean rearScreenDetailExtraBean = new RearScreenDetailExtraBean(false, null, null, null, null, 0L, 0, true, false, null, null, null, null, null, null, null, null, 130942, null);
            Intent intent = new Intent(context, (Class<?>) RearScreenDetailActivity.class);
            intent.putExtra(l3.c.aJ, string);
            intent.putExtra(l3.c.YI, string);
            intent.putExtra(l3.c.NF, resource);
            intent.putExtra(l3.c.nG, 1);
            intent.putExtra(l3.c.cJ, BidConstance.BID_SIGN);
            intent.putExtra(l3.c.dJ, rearScreenDetailExtraBean);
            if (zA) {
                intent.putExtra(RearScreenDetailActivity.f137522o, bean.localIdentify);
                intent.addFlags(603979776);
            }
            MethodRecorder.o(18870);
            return intent;
        }

        private a() {
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    @DebugMetadata(c = "com.android.thememanager.wallpaper.ai.handle.progress.DownloadAIVideoHandle", f = "DownloadAIVideoHandle.kt", i = {0, 0, 0, 1, 1, 1, 2, 2}, l = {71, 97, 106}, m = "onProcess", n = {"this", "bean", "tempPath", "this", "bean", "tempTargetFold", "this", "bean"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$0", "L$1"})
    static final class b extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        b(Continuation<? super b> continuation) {
            super(continuation);
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        @m
        public final Object invokeSuspend(@l Object obj) {
            MethodRecorder.i(18860);
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            Object objN = c.this.n(null, this);
            MethodRecorder.o(18860);
            return objN;
        }
    }

    /* JADX INFO: renamed from: com.android.thememanager.wallpaper.ai.handle.progress.c$c, reason: collision with other inner class name */
    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    @DebugMetadata(c = "com.android.thememanager.wallpaper.ai.handle.progress.DownloadAIVideoHandle$onProcess$2", f = "DownloadAIVideoHandle.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class C0587c extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ AIWallpaperBean $bean;
        final /* synthetic */ String $tempTargetFold;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C0587c(String str, AIWallpaperBean aIWallpaperBean, Continuation<? super C0587c> continuation) {
            super(2, continuation);
            this.$tempTargetFold = str;
            this.$bean = aIWallpaperBean;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            MethodRecorder.i(18883);
            C0587c c0587c = c.this.new C0587c(this.$tempTargetFold, this.$bean, continuation);
            MethodRecorder.o(18883);
            return c0587c;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            MethodRecorder.i(18882);
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                MethodRecorder.o(18882);
                throw illegalStateException;
            }
            ResultKt.throwOnFailure(obj);
            c.this.y(new File(this.$tempTargetFold), this.$bean);
            Unit unit = Unit.INSTANCE;
            MethodRecorder.o(18882);
            return unit;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            MethodRecorder.i(18884);
            Object objInvokeSuspend = ((C0587c) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            MethodRecorder.o(18884);
            return objInvokeSuspend;
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    @DebugMetadata(c = "com.android.thememanager.wallpaper.ai.handle.progress.DownloadAIVideoHandle$onProcess$downloadResponse$1", f = "DownloadAIVideoHandle.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class d extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Boolean>, Object> {
        final /* synthetic */ AIWallpaperBean $bean;
        final /* synthetic */ String $realDownloadUrl;
        final /* synthetic */ String $tempPath;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        d(AIWallpaperBean aIWallpaperBean, String str, String str2, Continuation<? super d> continuation) {
            super(2, continuation);
            this.$bean = aIWallpaperBean;
            this.$realDownloadUrl = str;
            this.$tempPath = str2;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            MethodRecorder.i(18873);
            d dVar = new d(this.$bean, this.$realDownloadUrl, this.$tempPath, continuation);
            MethodRecorder.o(18873);
            return dVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            MethodRecorder.i(18872);
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                MethodRecorder.o(18872);
                throw illegalStateException;
            }
            ResultKt.throwOnFailure(obj);
            if (!this.$bean.isBuildRearScreen() && !TextUtils.isEmpty(this.$bean.stylePicDownloadPath)) {
                AIWallpaperBean aIWallpaperBean = this.$bean;
                com.android.thememanager.basemodule.utils.image.b.k(aIWallpaperBean.stylePicDownloadPath, aIWallpaperBean.coverPicPath);
            }
            Boolean boolBoxBoolean = Boxing.boxBoolean(com.android.thememanager.basemodule.utils.image.b.k(this.$realDownloadUrl, this.$tempPath));
            MethodRecorder.o(18872);
            return boolBoxBoolean;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Boolean> continuation) {
            MethodRecorder.i(18874);
            Object objInvokeSuspend = ((d) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            MethodRecorder.o(18874);
            return objInvokeSuspend;
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    @DebugMetadata(c = "com.android.thememanager.wallpaper.ai.handle.progress.DownloadAIVideoHandle$onProcess$mamlFile$1", f = "DownloadAIVideoHandle.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    static final class e extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super File>, Object> {
        final /* synthetic */ AIWallpaperBean $bean;
        final /* synthetic */ String $tempTargetFold;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        e(AIWallpaperBean aIWallpaperBean, String str, Continuation<? super e> continuation) {
            super(2, continuation);
            this.$bean = aIWallpaperBean;
            this.$tempTargetFold = str;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            MethodRecorder.i(18918);
            e eVar = new e(this.$bean, this.$tempTargetFold, continuation);
            MethodRecorder.o(18918);
            return eVar;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) throws Throwable {
            MethodRecorder.i(18917);
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                MethodRecorder.o(18917);
                throw illegalStateException;
            }
            ResultKt.throwOnFailure(obj);
            com.android.thememanager.basemodule.resource.e.K0(this.$bean.videoPath, this.$tempTargetFold, null);
            File fileT = f0.t(new File(this.$tempTargetFold), "rearscreen");
            MethodRecorder.o(18917);
            return fileT;
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super File> continuation) throws Throwable {
            MethodRecorder.i(18919);
            Object objInvokeSuspend = ((e) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
            MethodRecorder.o(18919);
            return objInvokeSuspend;
        }
    }

    public c(@m String str) {
        this.f85502l = str;
    }

    private final File A(File file) {
        File file2;
        MethodRecorder.i(18895);
        File file3 = new File(file, "preview/preview_rearscreen_0.png");
        File file4 = null;
        if (!file3.isFile()) {
            file3 = null;
        }
        if (file3 != null) {
            MethodRecorder.o(18895);
            return file3;
        }
        File[] fileArrListFiles = new File(file, "preview").listFiles();
        if (fileArrListFiles != null) {
            int length = fileArrListFiles.length;
            int i10 = 0;
            while (true) {
                if (i10 >= length) {
                    file2 = null;
                    break;
                }
                file2 = fileArrListFiles[i10];
                if (file2.isFile()) {
                    String name = file2.getName();
                    Intrinsics.checkNotNullExpressionValue(name, "getName(...)");
                    if (StringsKt.endsWith(name, ".png", true)) {
                        break;
                    }
                }
                i10++;
            }
            if (file2 != null) {
                MethodRecorder.o(18895);
                return file2;
            }
        }
        for (File file5 : FilesKt.walkTopDown(file)) {
            File file6 = file5;
            if (file6.isFile()) {
                String name2 = file6.getName();
                Intrinsics.checkNotNullExpressionValue(name2, "getName(...)");
                if (StringsKt.contains((CharSequence) name2, (CharSequence) "preview", true)) {
                    String name3 = file6.getName();
                    Intrinsics.checkNotNullExpressionValue(name3, "getName(...)");
                    if (StringsKt.endsWith(name3, ".png", true)) {
                        file4 = file5;
                        break;
                    }
                } else {
                    continue;
                }
            }
        }
        File file7 = file4;
        MethodRecorder.o(18895);
        return file7;
    }

    private final void C(Activity activity, AIWallpaperBean aIWallpaperBean) {
        MethodRecorder.i(18897);
        Intent intentA = f85500m.a(activity, aIWallpaperBean);
        if (Intrinsics.areEqual(aIWallpaperBean.isNewTask, Boolean.TRUE)) {
            activity.startActivity(intentA);
        } else {
            activity.setResult(-1, intentA);
        }
        activity.finish();
        MethodRecorder.o(18897);
    }

    private final void D(AIWallpaperBean aIWallpaperBean) {
        Activity activityD;
        MethodRecorder.i(18896);
        if (aIWallpaperBean.isBuildRearScreen()) {
            if (!d5.b.f159530a.b(aIWallpaperBean.localIdentify) && e4.E()) {
                Activity activityD2 = m3.a.d();
                if (activityD2 instanceof RearScreenDetailActivity) {
                    if (com.android.thememanager.wallpaper.ai.core.b.f85429a.a(aIWallpaperBean.subScene) || Intrinsics.areEqual(aIWallpaperBean.subScene, "phoneCase")) {
                        aIWallpaperBean.isNewTask = Boolean.TRUE;
                    }
                    C(activityD2, aIWallpaperBean);
                }
            }
            MethodRecorder.o(18896);
            return;
        }
        if (com.android.thememanager.basemodule.utils.wallpaper.a.a()) {
            Activity activityD3 = m3.a.d();
            if (activityD3 != null && !d5.b.f159530a.b(aIWallpaperBean.localIdentify) && e4.E() && ((m3.a.d() instanceof WallpaperDetailActivity) || (m3.a.d() instanceof AIWallpaperResumeActivity))) {
                com.android.thememanager.mine.settings.wallpaper.edit.f fVarA = com.android.thememanager.mine.settings.wallpaper.edit.f.f71646a.a();
                String videoPath = aIWallpaperBean.videoPath;
                Intrinsics.checkNotNullExpressionValue(videoPath, "videoPath");
                com.android.thememanager.mine.settings.wallpaper.edit.f.g0(fVarA, videoPath, activityD3, false, false, 12, null);
            }
            MethodRecorder.o(18896);
            return;
        }
        if (!d5.b.f159530a.b(aIWallpaperBean.localIdentify) && e4.E() && (activityD = m3.a.d()) != null && (activityD instanceof WallpaperDetailActivity)) {
            Intent intent = new Intent(VideoDetailActivity.f85284x);
            intent.putExtra("path", aIWallpaperBean.videoPath);
            intent.putExtra(l3.c.LI, true);
            WallpaperDetailActivity wallpaperDetailActivity = (WallpaperDetailActivity) activityD;
            wallpaperDetailActivity.startActivity(intent);
            wallpaperDetailActivity.finish();
        }
        MethodRecorder.o(18896);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void y(File file, AIWallpaperBean aIWallpaperBean) {
        MethodRecorder.i(18894);
        try {
            File fileA = A(file);
            if (fileA == null) {
                z8.a.M(l(), "applyStyleCoverFromMtz: no preview image in " + file.getAbsolutePath(), new Object[0]);
                MethodRecorder.o(18894);
                return;
            }
            String str = aIWallpaperBean.coverPicPath;
            if (str == null || str.length() == 0) {
                aIWallpaperBean.coverPicPath = fileA.getAbsolutePath();
                z8.a.t(l(), "applyStyleCoverFromMtz: coverPicPath empty, use " + fileA.getAbsolutePath(), new Object[0]);
            } else {
                FilesKt.copyTo$default(fileA, new File(str), true, 0, 4, null);
                z3.i.d(str, 509);
                z8.a.t(l(), "applyStyleCoverFromMtz: " + fileA.getName() + " -> " + str, new Object[0]);
            }
            MethodRecorder.o(18894);
        } catch (Exception e10) {
            z8.a.M(l(), "applyStyleCoverFromMtz failed: " + e10.getMessage(), new Object[0]);
        }
    }

    @JvmStatic
    @l
    public static final Intent z(@l Context context, @l AIWallpaperBean aIWallpaperBean) {
        MethodRecorder.i(18898);
        Intent intentA = f85500m.a(context, aIWallpaperBean);
        MethodRecorder.o(18898);
        return intentA;
    }

    @m
    public final String B() {
        MethodRecorder.i(18892);
        String str = this.f85502l;
        MethodRecorder.o(18892);
        return str;
    }

    /* JADX WARN: Code duplicated, block: B:45:0x0140  */
    /* JADX WARN: Code duplicated, block: B:47:0x014c  */
    /* JADX WARN: Code duplicated, block: B:49:0x0169  */
    /* JADX WARN: Code duplicated, block: B:51:0x016d  */
    /* JADX WARN: Code duplicated, block: B:7:0x001e  */
    @Override // com.android.thememanager.wallpaper.ai.core.k
    @m
    protected Object n(@l AIWallpaperBean aIWallpaperBean, @l Continuation<? super k> continuation) {
        b bVar;
        String str;
        Object objWithContext;
        c cVar;
        String str2;
        Object objWithContext2;
        c cVar2;
        File file;
        CoroutineDispatcher io2;
        C0587c c0587c;
        c cVar3;
        AIWallpaperBean aIWallpaperBean2 = aIWallpaperBean;
        MethodRecorder.i(18893);
        if (continuation instanceof b) {
            bVar = (b) continuation;
            int i10 = bVar.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                bVar.label = i10 - Integer.MIN_VALUE;
            } else {
                bVar = new b(continuation);
            }
        } else {
            bVar = new b(continuation);
        }
        Object obj = bVar.result;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i11 = bVar.label;
        if (i11 != 0) {
            if (i11 == 1) {
                String str3 = (String) bVar.L$2;
                AIWallpaperBean aIWallpaperBean3 = (AIWallpaperBean) bVar.L$1;
                cVar = (c) bVar.L$0;
                ResultKt.throwOnFailure(obj);
                str = str3;
                aIWallpaperBean2 = aIWallpaperBean3;
                objWithContext = obj;
            } else if (i11 == 2) {
                String str4 = (String) bVar.L$2;
                AIWallpaperBean aIWallpaperBean4 = (AIWallpaperBean) bVar.L$1;
                cVar2 = (c) bVar.L$0;
                ResultKt.throwOnFailure(obj);
                str2 = str4;
                aIWallpaperBean2 = aIWallpaperBean4;
                objWithContext2 = obj;
                file = (File) objWithContext2;
                if (file == null) {
                    com.android.thememanager.wallpaper.ai.handle.progress.d dVarE = e5.b.f161782a.e(1013, "file parse failed");
                    MethodRecorder.o(18893);
                    return dVarE;
                }
                aIWallpaperBean2.mtzLocalUrl = file.getAbsolutePath();
                io2 = Dispatchers.getIO();
                c0587c = cVar2.new C0587c(str2, aIWallpaperBean2, null);
                bVar.L$0 = cVar2;
                bVar.L$1 = aIWallpaperBean2;
                bVar.L$2 = null;
                bVar.label = 3;
                if (BuildersKt.withContext(io2, c0587c, bVar) == coroutine_suspended) {
                    MethodRecorder.o(18893);
                    return coroutine_suspended;
                }
                cVar3 = cVar2;
            } else {
                if (i11 != 3) {
                    IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    MethodRecorder.o(18893);
                    throw illegalStateException;
                }
                aIWallpaperBean2 = (AIWallpaperBean) bVar.L$1;
                cVar3 = (c) bVar.L$0;
                ResultKt.throwOnFailure(obj);
            }
            cVar3.u(aIWallpaperBean2);
            cVar = cVar3;
            cVar.D(aIWallpaperBean2);
            aIWallpaperBean2.taskStatus = 3;
            com.android.thememanager.wallpaper.ai.handle.progress.a aVar = new com.android.thememanager.wallpaper.ai.handle.progress.a();
            MethodRecorder.o(18893);
            return aVar;
        }
        ResultKt.throwOnFailure(obj);
        str = com.android.thememanager.basemodule.resource.constants.b.X + f0.g(aIWallpaperBean2.bizId);
        aIWallpaperBean2.videoDownloadPath = this.f85502l;
        String strA = aIWallpaperBean2.isBuildRearScreen() ? com.android.thememanager.util.b.a(aIWallpaperBean2.aesKey, aIWallpaperBean2.mtzUrl) : this.f85502l;
        CoroutineDispatcher io3 = Dispatchers.getIO();
        d dVar = new d(aIWallpaperBean2, strA, str, null);
        bVar.L$0 = this;
        bVar.L$1 = aIWallpaperBean2;
        bVar.L$2 = str;
        bVar.label = 1;
        objWithContext = BuildersKt.withContext(io3, dVar, bVar);
        if (objWithContext == coroutine_suspended) {
            MethodRecorder.o(18893);
            return coroutine_suspended;
        }
        cVar = this;
        boolean zBooleanValue = ((Boolean) objWithContext).booleanValue();
        aIWallpaperBean2.videoPath = str;
        if (f0.e(str)) {
            if (new File(str).length() == 0) {
                com.android.thememanager.wallpaper.ai.handle.progress.d dVarE2 = e5.b.f161782a.e(1013, "下载失败");
                MethodRecorder.o(18893);
                return dVarE2;
            }
        } else if (!zBooleanValue) {
            com.android.thememanager.wallpaper.ai.handle.progress.d dVarE3 = e5.b.f161782a.e(1013, "下载失败");
            MethodRecorder.o(18893);
            return dVarE3;
        }
        if (aIWallpaperBean2.isBuildRearScreen()) {
            str2 = com.android.thememanager.basemodule.resource.constants.b.Y + f0.g(aIWallpaperBean2.localIdentify) + com.google.firebase.sessions.settings.c.f109305i;
            CoroutineDispatcher io4 = Dispatchers.getIO();
            e eVar = new e(aIWallpaperBean2, str2, null);
            bVar.L$0 = cVar;
            bVar.L$1 = aIWallpaperBean2;
            bVar.L$2 = str2;
            bVar.label = 2;
            objWithContext2 = BuildersKt.withContext(io4, eVar, bVar);
            if (objWithContext2 == coroutine_suspended) {
                MethodRecorder.o(18893);
                return coroutine_suspended;
            }
            cVar2 = cVar;
            file = (File) objWithContext2;
            if (file == null) {
                com.android.thememanager.wallpaper.ai.handle.progress.d dVarE4 = e5.b.f161782a.e(1013, "file parse failed");
                MethodRecorder.o(18893);
                return dVarE4;
            }
            aIWallpaperBean2.mtzLocalUrl = file.getAbsolutePath();
            io2 = Dispatchers.getIO();
            c0587c = cVar2.new C0587c(str2, aIWallpaperBean2, null);
            bVar.L$0 = cVar2;
            bVar.L$1 = aIWallpaperBean2;
            bVar.L$2 = null;
            bVar.label = 3;
            if (BuildersKt.withContext(io2, c0587c, bVar) == coroutine_suspended) {
                MethodRecorder.o(18893);
                return coroutine_suspended;
            }
            cVar3 = cVar2;
            cVar3.u(aIWallpaperBean2);
            cVar = cVar3;
        }
        cVar.D(aIWallpaperBean2);
        aIWallpaperBean2.taskStatus = 3;
        com.android.thememanager.wallpaper.ai.handle.progress.a aVar2 = new com.android.thememanager.wallpaper.ai.handle.progress.a();
        MethodRecorder.o(18893);
        return aVar2;
    }
}
