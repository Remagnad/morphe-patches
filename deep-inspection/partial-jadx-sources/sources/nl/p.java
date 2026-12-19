package nl;

import android.app.WallpaperManager;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Picture;
import android.graphics.Point;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.Display;
import android.view.View;
import android.view.WindowManager;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.ModelFeature;
import dagger.hilt.android.qualifiers.ApplicationContext;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import javax.inject.Inject;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;

/* JADX INFO: loaded from: classes2.dex */
public final class p implements LogTag {

    @Inject
    public DeviceStatusSource deviceStatusSource;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f18298e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineDispatcher f18299h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final GlobalSettingsDataSource f18300i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f18301j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f18302k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final SettingsKey f18303l;

    @Inject
    public p(@ApplicationContext Context context, CoroutineDispatcher coroutineDispatcher, GlobalSettingsDataSource globalSettingsDataSource) {
        gi.k.m(context, "appContext");
        gi.k.m(coroutineDispatcher, "mainDispatcher");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.f18298e = context;
        this.f18299h = coroutineDispatcher;
        this.f18300i = globalSettingsDataSource;
        this.f18301j = "ViewFileUtils";
        this.f18303l = new SettingsKey(SettingsKey.Type.SYSTEM, "homescreen_preview_image_status", SettingsKey.Data.INT, 0);
    }

    public final String a() {
        Context context = this.f18298e;
        File cacheDir = context.getCacheDir();
        String absolutePath = (cacheDir == null || !cacheDir.exists()) ? "" : context.getCacheDir().getAbsolutePath();
        if (TextUtils.isEmpty(absolutePath)) {
            return "";
        }
        Resources resources = context.getResources();
        Configuration configuration = resources != null ? resources.getConfiguration() : null;
        DeviceStatusSource deviceStatusSource = this.deviceStatusSource;
        if (deviceStatusSource == null) {
            gi.k.Z("deviceStatusSource");
            throw null;
        }
        if (deviceStatusSource.isCoverState(true)) {
            return com.honeyspace.ui.common.parser.a.j(absolutePath, "/homescreenPreview_Sub.png");
        }
        if (c()) {
            if (configuration != null && configuration.orientation == 2) {
                return com.honeyspace.ui.common.parser.a.j(absolutePath, "/homescreenPreviewLand.png");
            }
        }
        return com.honeyspace.ui.common.parser.a.j(absolutePath, "/homescreenPreview.png");
    }

    public final boolean b() {
        return this.f18302k;
    }

    public final boolean c() {
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            return true;
        }
        if (!companion.isFoldModel()) {
            return false;
        }
        DeviceStatusSource deviceStatusSource = this.deviceStatusSource;
        if (deviceStatusSource != null) {
            return deviceStatusSource.isMainState(true);
        }
        gi.k.Z("deviceStatusSource");
        throw null;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    public final Object d(View view, String str, int i6, int i10, boolean z2, Continuation continuation) throws Throwable {
        n nVar;
        p pVar;
        Picture picture;
        FileOutputStream fileOutputStream;
        Display defaultDisplay;
        if (continuation instanceof n) {
            nVar = (n) continuation;
            int i11 = nVar.f18295m;
            if ((i11 & Integer.MIN_VALUE) != 0) {
                nVar.f18295m = i11 - Integer.MIN_VALUE;
            } else {
                nVar = new n(this, continuation);
            }
        } else {
            nVar = new n(this, continuation);
        }
        Object obj = nVar.f18293k;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i12 = nVar.f18295m;
        FileOutputStream fileOutputStream2 = null;
        if (i12 == 0) {
            uh.a.l0(obj);
            LogTagBuildersKt.info(this, "saveToPng path=" + str + " " + i6 + " " + i10);
            Picture picture2 = new Picture();
            Canvas canvasBeginRecording = picture2.beginRecording(i6, i10);
            gi.k.l(canvasBeginRecording, "picture.beginRecording(\n…         height\n        )");
            o oVar = new o(view, canvasBeginRecording, null);
            nVar.f18289e = this;
            nVar.f18290h = str;
            nVar.f18291i = picture2;
            nVar.f18292j = z2;
            nVar.f18295m = 1;
            if (BuildersKt.withContext(this.f18299h, oVar, nVar) == coroutine_suspended) {
                return coroutine_suspended;
            }
            pVar = this;
            picture = picture2;
        } else {
            if (i12 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            z2 = nVar.f18292j;
            picture = nVar.f18291i;
            str = nVar.f18290h;
            pVar = nVar.f18289e;
            uh.a.l0(obj);
        }
        picture.endRecording();
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(picture);
        gi.k.l(bitmapCreateBitmap, "createBitmap(picture)");
        if (z2) {
            pVar.getClass();
            Point point = new Point();
            Context context = pVar.f18298e;
            WindowManager windowManager = (WindowManager) context.getSystemService(WindowManager.class);
            if (windowManager != null && (defaultDisplay = windowManager.getDefaultDisplay()) != null) {
                defaultDisplay.getRealSize(point);
            }
            Drawable drawable = WallpaperManager.getInstance(context).getDrawable();
            Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(point.x, point.y, Bitmap.Config.ARGB_8888);
            gi.k.l(bitmapCreateBitmap2, "createBitmap(size.x, siz… Bitmap.Config.ARGB_8888)");
            if (drawable != null) {
                Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(((BitmapDrawable) drawable).getBitmap(), point.x, point.y, false);
                Canvas canvas = new Canvas(bitmapCreateBitmap2);
                canvas.drawBitmap(t5.f.t(bitmapCreateScaledBitmap), 0.0f, 0.0f, (Paint) null);
                canvas.drawBitmap(t5.f.t(bitmapCreateBitmap), 0.0f, 0.0f, (Paint) null);
            }
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            bitmapCreateBitmap2.compress(Bitmap.CompressFormat.JPEG, 50, byteArrayOutputStream);
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            bitmapCreateBitmap = Bitmap.createScaledBitmap(BitmapFactory.decodeByteArray(byteArray, 0, byteArray.length), point.x / 5, point.y / 5, true);
            gi.k.l(bitmapCreateBitmap, "createScaledBitmap(\n    …           true\n        )");
        }
        File file = new File(str);
        LogTagBuildersKt.info(pVar, "saveToPng start.");
        pVar.getClass();
        LogTagBuildersKt.info(pVar, "ready");
        pVar.f18302k = true;
        pVar.f18300i.put(pVar.f18303l, 0);
        try {
            try {
                try {
                    file.createNewFile();
                    fileOutputStream = new FileOutputStream(file);
                    try {
                        bitmapCreateBitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
                        fileOutputStream.close();
                    } catch (Exception e3) {
                        e = e3;
                        fileOutputStream2 = fileOutputStream;
                        e.printStackTrace();
                        if (fileOutputStream2 != null) {
                            fileOutputStream2.close();
                        }
                        LogTagBuildersKt.info(pVar, "saveToPng finished.");
                        LogTagBuildersKt.info(pVar, "finished");
                        pVar.f18302k = false;
                        pVar.f18300i.put(pVar.f18303l, 1);
                        return mm.n.f17980a;
                    } catch (Throwable th2) {
                        th = th2;
                        if (fileOutputStream != null) {
                            try {
                                fileOutputStream.close();
                            } catch (Exception e10) {
                                e10.printStackTrace();
                            }
                        }
                        throw th;
                    }
                } catch (Exception e11) {
                    e = e11;
                }
            } catch (Throwable th3) {
                th = th3;
                fileOutputStream = fileOutputStream2;
            }
        } catch (Exception e12) {
            e12.printStackTrace();
        }
        LogTagBuildersKt.info(pVar, "saveToPng finished.");
        LogTagBuildersKt.info(pVar, "finished");
        pVar.f18302k = false;
        pVar.f18300i.put(pVar.f18303l, 1);
        return mm.n.f17980a;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f18301j;
    }
}
