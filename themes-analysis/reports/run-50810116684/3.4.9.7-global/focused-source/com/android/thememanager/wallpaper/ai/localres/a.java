package com.android.thememanager.wallpaper.ai.localres;

import android.os.updater.MD5;
import com.android.thememanager.basemodule.ai.db.AIGenerateDbManager;
import com.android.thememanager.basemodule.ai.db.AIWallpaperBean;
import com.android.thememanager.basemodule.model.PrecustSystemWallpaperInfo;
import com.android.thememanager.basemodule.resource.constants.c;
import com.google.gson.Gson;
import com.google.gson.JsonArray;
import com.google.gson.JsonElement;
import com.google.gson.JsonObject;
import com.miui.maml.widget.edit.MamlDownloadStatusKt;
import com.miui.miapm.block.core.MethodRecorder;
import com.rearScreen.bean.RearScreenListItemBean;
import com.rearScreen.manager.h;
import java.io.File;
import java.util.ArrayList;
import java.util.List;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.ArraysKt;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.SourceDebugExtension;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import l3.e;
import mg.l;
import mg.m;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes9.dex */
public final class a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @l
    public static final String f85541b = "AiWallpaper";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @l
    private static final String f85542c = "/system/media/wallpaper/ai_wallpaper/";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    @l
    private static final String f85543d = "wallpaper_config.json";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f85544e = 1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f85545f = 1;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f85546g = 5;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @l
    public static final C0589a f85540a = new C0589a(null);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    @l
    private static final String[] f85547h = {"9A330923BA9FFBC678D70124E07E5462", "9E38B9E7111D91B294C994FEC3C35716"};

    /* JADX INFO: renamed from: com.android.thememanager.wallpaper.ai.localres.a$a, reason: collision with other inner class name */
    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public static final class C0589a {

        /* JADX INFO: renamed from: com.android.thememanager.wallpaper.ai.localres.a$a$a, reason: collision with other inner class name */
        /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
        @DebugMetadata(c = "com.android.thememanager.wallpaper.ai.localres.LocalDefaultRes$Companion$loadMtzFromDisk$2", f = "LocalDefaultRes.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        @SourceDebugExtension({"SMAP\nLocalDefaultRes.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LocalDefaultRes.kt\ncom/android/thememanager/wallpaper/ai/localres/LocalDefaultRes$Companion$loadMtzFromDisk$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,143:1\n774#2:144\n865#2,2:145\n1872#2,3:147\n*S KotlinDebug\n*F\n+ 1 LocalDefaultRes.kt\ncom/android/thememanager/wallpaper/ai/localres/LocalDefaultRes$Companion$loadMtzFromDisk$2\n*L\n66#1:144\n66#1:145,2\n67#1:147,3\n*E\n"})
        static final class C0590a extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;

            C0590a(Continuation<? super C0590a> continuation) {
                super(2, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                MethodRecorder.i(18677);
                C0590a c0590a = new C0590a(continuation);
                MethodRecorder.o(18677);
                return c0590a;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                Unit unit;
                MethodRecorder.i(18676);
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    MethodRecorder.o(18676);
                    throw illegalStateException;
                }
                ResultKt.throwOnFailure(obj);
                try {
                    List<RearScreenListItemBean> listD = h.f139732f.a().D("ai");
                    if (listD != null) {
                        ArrayList arrayList = new ArrayList();
                        for (Object obj2 : listD) {
                            if (Intrinsics.areEqual(((RearScreenListItemBean) obj2).getResType(), "ai")) {
                                arrayList.add(obj2);
                            }
                        }
                        int size = arrayList.size();
                        int i10 = 0;
                        int i11 = 0;
                        while (i11 < size) {
                            Object obj3 = arrayList.get(i11);
                            i11++;
                            int i12 = i10 + 1;
                            if (i10 < 0) {
                                CollectionsKt.throwIndexOverflow();
                            }
                            a.f85540a.c((RearScreenListItemBean) obj3, i10);
                            i10 = i12;
                        }
                        unit = Unit.INSTANCE;
                    } else {
                        unit = null;
                    }
                } catch (Exception e10) {
                    z8.a.n("AiWallpaper", "loadMtzFromDisk fail " + e10, new Object[0]);
                    unit = Unit.INSTANCE;
                }
                MethodRecorder.o(18676);
                return unit;
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                MethodRecorder.i(18678);
                Object objInvokeSuspend = ((C0590a) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
                MethodRecorder.o(18678);
                return objInvokeSuspend;
            }
        }

        /* JADX INFO: renamed from: com.android.thememanager.wallpaper.ai.localres.a$a$b */
        /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
        @DebugMetadata(c = "com.android.thememanager.wallpaper.ai.localres.LocalDefaultRes$Companion$loadResFromDisk$2", f = "LocalDefaultRes.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
        @SourceDebugExtension({"SMAP\nLocalDefaultRes.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LocalDefaultRes.kt\ncom/android/thememanager/wallpaper/ai/localres/LocalDefaultRes$Companion$loadResFromDisk$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,143:1\n1872#2,3:144\n*S KotlinDebug\n*F\n+ 1 LocalDefaultRes.kt\ncom/android/thememanager/wallpaper/ai/localres/LocalDefaultRes$Companion$loadResFromDisk$2\n*L\n46#1:144,3\n*E\n"})
        static final class b extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            int label;

            b(Continuation<? super b> continuation) {
                super(2, continuation);
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                MethodRecorder.i(18674);
                b bVar = new b(continuation);
                MethodRecorder.o(18674);
                return bVar;
            }

            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
            public final Object invokeSuspend(Object obj) {
                MethodRecorder.i(18673);
                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                if (this.label != 0) {
                    IllegalStateException illegalStateException = new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    MethodRecorder.o(18673);
                    throw illegalStateException;
                }
                ResultKt.throwOnFailure(obj);
                try {
                    Gson gson = new Gson();
                    File file = new File(c.fw);
                    if (!file.exists()) {
                        z8.a.n("AiWallpaper", "loadResFromDisk: config not exists " + file.getAbsolutePath(), new Object[0]);
                        Unit unit = Unit.INSTANCE;
                        MethodRecorder.o(18673);
                        return unit;
                    }
                    String text$default = FilesKt.readText$default(file, null, 1, null);
                    JsonObject jsonObject = (JsonObject) gson.fromJson(text$default, JsonObject.class);
                    z8.a.t("AiWallpaper", "jsonObject: " + text$default, new Object[0]);
                    JsonArray asJsonArray = jsonObject.get(e.JL).getAsJsonArray();
                    Intrinsics.checkNotNull(asJsonArray);
                    int i10 = 0;
                    for (JsonElement jsonElement : asJsonArray) {
                        int i11 = i10 + 1;
                        if (i10 < 0) {
                            CollectionsKt.throwIndexOverflow();
                        }
                        JsonObject asJsonObject = jsonElement.getAsJsonObject();
                        C0589a c0589a = a.f85540a;
                        Intrinsics.checkNotNull(asJsonObject);
                        c0589a.d(i10, asJsonObject);
                        i10 = i11;
                    }
                    Unit unit2 = Unit.INSTANCE;
                    MethodRecorder.o(18673);
                    return unit2;
                } catch (Exception e10) {
                    z8.a.n("AiWallpaper", "loadResFromDisk fail " + e10, new Object[0]);
                }
            }

            @Override // kotlin.jvm.functions.Function2
            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                MethodRecorder.i(18675);
                Object objInvokeSuspend = ((b) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
                MethodRecorder.o(18675);
                return objInvokeSuspend;
            }
        }

        public /* synthetic */ C0589a(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void c(RearScreenListItemBean rearScreenListItemBean, int i10) {
            MethodRecorder.i(18671);
            if (rearScreenListItemBean != null) {
                try {
                    String resLocalPath = rearScreenListItemBean.getResLocalPath();
                    if (resLocalPath == null) {
                        MethodRecorder.o(18671);
                        return;
                    }
                    String md5Digest = MD5.getMd5Digest(resLocalPath);
                    int i11 = !ArraysKt.contains(a.f85547h, md5Digest) ? 1 : 0;
                    AIWallpaperBean aIWallpaperBean = new AIWallpaperBean(md5Digest);
                    aIWallpaperBean.bizId = md5Digest;
                    aIWallpaperBean.coverPicPath = rearScreenListItemBean.getResPreviewPath();
                    aIWallpaperBean.createTime = i10;
                    aIWallpaperBean.state = "Complete";
                    aIWallpaperBean.sourceType = 1;
                    aIWallpaperBean.buildRearScreen = 1;
                    aIWallpaperBean.mtzLocalUrl = resLocalPath;
                    aIWallpaperBean.generatedContentType = 5;
                    JsonObject jsonObject = new JsonObject();
                    jsonObject.addProperty("PARAM_DYNAMIC", Integer.valueOf(i11));
                    aIWallpaperBean.stateExtraInfo = new Gson().toJson((JsonElement) jsonObject);
                    AIGenerateDbManager.INSTANCE.getAIGenerateDao().insertAIGenerate(aIWallpaperBean);
                } catch (Exception e10) {
                    z8.a.n("AiWallpaper", "generateMtzWallPaper fail " + e10, new Object[0]);
                }
            }
            MethodRecorder.o(18671);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final void d(int i10, JsonObject jsonObject) {
            long j10;
            MethodRecorder.i(18672);
            String asString = jsonObject.get("thumbPath").getAsString();
            jsonObject.get("originPath").getAsString();
            String asString2 = jsonObject.get("localPath").getAsString();
            jsonObject.get("type").getAsString();
            String asString3 = jsonObject.get("previewPath").getAsString();
            String asString4 = jsonObject.get("downloadPath").getAsString();
            String asString5 = jsonObject.get(PrecustSystemWallpaperInfo.FILE_SIZE_IN_KB).getAsString();
            jsonObject.get("productUuid").getAsString();
            String asString6 = jsonObject.get(MamlDownloadStatusKt.EXTRA_ID).getAsString();
            try {
                String asString7 = jsonObject.get("resCreateTime").getAsString();
                Intrinsics.checkNotNullExpressionValue(asString7, "getAsString(...)");
                j10 = Long.parseLong(asString7);
            } catch (Exception unused) {
                j10 = 0;
            }
            String md5Digest = MD5.getMd5Digest(asString);
            if (j10 == 0) {
                j10 = i10;
            }
            JsonObject jsonObject2 = new JsonObject();
            Intrinsics.checkNotNull(asString5);
            jsonObject2.addProperty("sizeBytes", Long.valueOf(Long.parseLong(asString5)));
            jsonObject2.addProperty(MamlDownloadStatusKt.EXTRA_ID, asString6);
            String json = new Gson().toJson((JsonElement) jsonObject2);
            AIWallpaperBean aIWallpaperBean = new AIWallpaperBean(md5Digest);
            aIWallpaperBean.bizId = md5Digest;
            aIWallpaperBean.coverPicPath = asString;
            aIWallpaperBean.createTime = j10;
            aIWallpaperBean.state = "Complete";
            aIWallpaperBean.sourceType = 1;
            aIWallpaperBean.videoPath = asString2;
            aIWallpaperBean.videoInfoExtra = json;
            aIWallpaperBean.videoPreviewPath = asString3;
            aIWallpaperBean.videoDownloadPath = asString4;
            AIGenerateDbManager.INSTANCE.getAIGenerateDao().insertAIGenerate(aIWallpaperBean);
            MethodRecorder.o(18672);
        }

        @m
        public final Object e(@l Continuation<? super Unit> continuation) {
            MethodRecorder.i(18670);
            Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new C0590a(null), continuation);
            MethodRecorder.o(18670);
            return objWithContext;
        }

        @m
        public final Object f(@l Continuation<? super Unit> continuation) {
            MethodRecorder.i(18669);
            Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new b(null), continuation);
            if (objWithContext == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                MethodRecorder.o(18669);
                return objWithContext;
            }
            Unit unit = Unit.INSTANCE;
            MethodRecorder.o(18669);
            return unit;
        }

        private C0589a() {
        }
    }
}
