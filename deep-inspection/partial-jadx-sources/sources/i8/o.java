package i8;

import android.app.WallpaperManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.ParcelFileDescriptor;
import android.os.Trace;
import android.os.UserHandle;
import android.provider.Settings;
import android.view.Display;
import android.view.SemBlurInfo;
import android.view.WindowManager;
import androidx.lifecycle.ViewModel;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.UserHandleWrapper;
import com.honeyspace.sdk.database.field.DisplayType;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.transition.utils.TransitionUtils;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.qualifiers.ApplicationContext;
import f.h0;
import java.io.FileInputStream;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableStateFlow;
import kotlinx.coroutines.flow.StateFlow;
import kotlinx.coroutines.flow.StateFlowKt;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class o extends ViewModel implements LogTag {
    public float A;
    public float B;
    public float C;
    public float D;
    public float E;
    public int F;
    public boolean G;
    public final n H;
    public final h0 I;

    @Inject
    public BackgroundUtils backgroundUtils;

    @Inject
    public DeviceStatusSource deviceStatusSource;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f14159e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f14160h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final GlobalSettingsDataSource f14161i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f14162j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final LinkedHashMap f14163k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final MutableStateFlow f14164l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final StateFlow f14165m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final LinkedHashMap f14166n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final LinkedHashMap f14167o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final LinkedHashMap f14168p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f14169q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Bitmap f14170r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f14171s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public float f14172t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f14173u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f14174v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f14175x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f14176y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public float f14177z;

    @Inject
    public o(@ApplicationContext Context context, CoroutineScope coroutineScope, GlobalSettingsDataSource globalSettingsDataSource) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "applicationScope");
        gi.k.m(globalSettingsDataSource, "globalSettingsDataSource");
        this.f14159e = context;
        this.f14160h = coroutineScope;
        this.f14161i = globalSettingsDataSource;
        this.f14162j = "CapturedBlurViewModel";
        this.f14163k = new LinkedHashMap();
        MutableStateFlow MutableStateFlow = StateFlowKt.MutableStateFlow(Boolean.FALSE);
        this.f14164l = MutableStateFlow;
        this.f14165m = FlowKt.asStateFlow(MutableStateFlow);
        this.f14166n = new LinkedHashMap();
        LinkedHashMap linkedHashMap = new LinkedHashMap();
        this.f14167o = linkedHashMap;
        this.f14168p = new LinkedHashMap();
        this.w = c();
        this.f14177z = context.getResources().getInteger(R.integer.wallpaper_view_blur_saturation);
        this.A = context.getResources().getInteger(R.integer.wallpaper_view_blur_curve);
        this.B = context.getResources().getInteger(R.integer.wallpaper_view_blur_min_x);
        this.C = context.getResources().getInteger(R.integer.wallpaper_view_blur_max_x);
        this.D = context.getResources().getInteger(R.integer.wallpaper_view_blur_min_y);
        Rect rectD = d();
        int iHeight = rectD.height();
        int iWidth = rectD.width();
        iHeight = iHeight < iWidth ? iWidth : iHeight;
        int iHeight2 = rectD.height();
        int iWidth2 = rectD.width();
        iHeight2 = iHeight2 > iWidth2 ? iWidth2 : iHeight2;
        boolean z2 = false;
        linkedHashMap.put(0, new Rect(0, 0, iHeight2, iHeight));
        linkedHashMap.put(Integer.valueOf(GestureMotionDetector.DEGREE_180), new Rect(0, 0, iHeight2, iHeight));
        linkedHashMap.put(90, new Rect(0, 0, iHeight, iHeight2));
        linkedHashMap.put(270, new Rect(0, 0, iHeight, iHeight2));
        if (f() && !h()) {
            z2 = true;
        }
        this.f14176y = z2;
        FlowKt.launchIn(FlowKt.flowOn(FlowKt.onEach(globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getMINIMAL_BATTERY_USE()), new l(this, null)), Dispatchers.getMain()), coroutineScope);
        this.H = new n(this, new Handler());
        this.I = new h0(3, this);
    }

    public static Bitmap i(Bitmap bitmap, float f10, boolean z2) {
        if (!z2 && Rune.Companion.getSUPPORT_TABLET_TYPE()) {
            return bitmap;
        }
        Matrix matrix = new Matrix();
        matrix.postRotate(f10);
        return Bitmap.createBitmap(bitmap, 0, 0, bitmap.getWidth(), bitmap.getHeight(), matrix, true);
    }

    public final Bitmap a(Bitmap bitmap, int i6, int i10) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (width < i6 && height < i10) {
            return bitmap;
        }
        int i11 = i6 > width ? width : i6;
        int i12 = i10 > height ? height : i10;
        if (i11 == width) {
            float f10 = (i11 * i10) / i6;
            float f11 = height;
            if (f10 > f11) {
                f10 = f11;
            }
            i12 = (int) f10;
        } else if (i12 == height) {
            float f12 = (i6 * i12) / i10;
            float f13 = width;
            if (f12 > f13) {
                f12 = f13;
            }
            i11 = (int) f12;
        }
        if (i11 > 0 && i12 > 0) {
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap, width > i11 ? (width - i11) / 2 : 0, height > i12 ? (height - i12) / 2 : 0, i11, i12);
            gi.k.l(bitmapCreateBitmap, "createBitmap(bitmap, x, y, cropWidth, cropHeight)");
            return bitmapCreateBitmap;
        }
        StringBuilder sbS = android.support.v4.media.e.s("cropCenterBitmap: bitmap is not ready - w=", i6, " h=", i10, " width=");
        sbS.append(width);
        sbS.append(" height=");
        sbS.append(height);
        LogTagBuildersKt.info(this, sbS.toString());
        return bitmap;
    }

    public final SemBlurInfo.Builder b() {
        Bitmap bitmap = this.f14170r;
        if (bitmap != null) {
            return new SemBlurInfo.Builder(1).setColorCurve(this.f14177z, this.A, this.B, this.C, this.D, this.E).setBitmap(bitmap).setRadius(52);
        }
        return null;
    }

    public final int c() {
        Display display = this.f14159e.getDisplay();
        if (display == null) {
            return 0;
        }
        int rotation = display.getRotation();
        if (rotation == 1) {
            return 270;
        }
        if (rotation != 2) {
            return rotation != 3 ? 0 : 90;
        }
        return GestureMotionDetector.DEGREE_180;
    }

    public final Rect d() {
        Rect bounds = ((WindowManager) this.f14159e.getSystemService(WindowManager.class)).getCurrentWindowMetrics().getBounds();
        gi.k.l(bounds, "context.getSystemService…rrentWindowMetrics.bounds");
        return bounds;
    }

    public final boolean e() {
        Iterator it = this.f14166n.values().iterator();
        while (it.hasNext()) {
            if (((Boolean) it.next()).booleanValue()) {
                return true;
            }
        }
        return false;
    }

    public final boolean f() {
        try {
            Class<?> cls = Class.forName("android.app.WallpaperManager");
            Class cls2 = Integer.TYPE;
            gi.k.l(cls2, "TYPE");
            try {
                Method declaredMethod = cls.getDeclaredMethod("isLiveWallpaper", (Class[]) Arrays.copyOf(new Class[]{cls2}, 1));
                if (declaredMethod == null) {
                    LogTagBuildersKt.info(this, "isLiveWallpaper: isLiveWallpaper() method is null");
                    return false;
                }
                Object[] objArr = new Object[1];
                objArr[0] = Integer.valueOf(this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue() ? 5 : 17);
                try {
                    LogTagBuildersKt.info(this, "isLiveWallpaper: invoke isLiveWallpaper method");
                    Object objInvoke = declaredMethod.invoke(WallpaperManager.getInstance(this.f14159e), Arrays.copyOf(objArr, 1));
                    gi.k.k(objInvoke, "null cannot be cast to non-null type kotlin.Boolean");
                    return ((Boolean) objInvoke).booleanValue();
                } catch (Exception e3) {
                    LogTagBuildersKt.info(this, String.valueOf(e3));
                    return false;
                }
            } catch (NoSuchMethodException e10) {
                LogTagBuildersKt.info(this, String.valueOf(e10));
                return false;
            }
        } catch (ClassNotFoundException e11) {
            LogTagBuildersKt.info(this, String.valueOf(e11));
            return false;
        }
    }

    public final boolean g() {
        return this.G;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f14162j;
    }

    public final boolean h() {
        q qVar = new q();
        Object objA = qVar.a(this.f14159e, this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue() ? 5 : 17, UserHandle.semGetMyUserId());
        if (objA != null) {
            return qVar.b(objA);
        }
        LogTagBuildersKt.info(this, "isStaticImageTypeWallpaper: properties is null!");
        return false;
    }

    public final Bitmap j(Rect rect, Bitmap bitmap, int i6, int i10, int i11) {
        if (rect == null || rect.right <= rect.left || rect.bottom <= rect.top) {
            LogTagBuildersKt.info(this, "scaleCroppedBitmap: rect is invalid");
            return a(bitmap, i6, i10);
        }
        LogTagBuildersKt.info(this, "scaleCroppedBitmap: original " + rect);
        if (bitmap.getWidth() < rect.right || bitmap.getHeight() < rect.bottom) {
            float width = bitmap.getWidth() / rect.right;
            float height = bitmap.getHeight() / rect.bottom;
            if (width > height) {
                width = height;
            }
            Rect rect2 = new Rect((int) (rect.left * width), (int) (rect.top * width), (int) (rect.right * width), (int) (rect.bottom * width));
            LogTagBuildersKt.info(this, "scaleCroppedBitmap: scaled " + rect2);
            rect = rect2;
        }
        Rect rect3 = (Rect) this.f14167o.get(Integer.valueOf(i11));
        if (rect3 != null && rect.width() == rect.height() && rect3.width() != rect3.height()) {
            return a(bitmap, rect3.width(), rect3.height());
        }
        if (rect.left == 0 && rect.top == 0 && rect.right == bitmap.getWidth() && rect.bottom == bitmap.getHeight()) {
            return a(bitmap, i6, i10);
        }
        int i12 = rect.left;
        int i13 = rect.top;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap, i12, i13, rect.right - i12, rect.bottom - i13);
        gi.k.l(bitmapCreateBitmap, "createBitmap(\n          …ttom - rect.top\n        )");
        return bitmapCreateBitmap;
    }

    public final void k() {
        boolean z2 = this.f14171s;
        Context context = this.f14159e;
        if (!z2) {
            if (!(!(this.E == ((float) context.getResources().getInteger(R.integer.wallpaper_view_blur_max_y))))) {
                return;
            }
        }
        this.f14171s = false;
        this.E = context.getResources().getInteger(R.integer.wallpaper_view_blur_max_y);
        this.f14164l.tryEmit(Boolean.valueOf(!((Boolean) this.f14165m.getValue()).booleanValue()));
    }

    /* JADX WARN: Code duplicated, block: B:101:0x01ea  */
    /* JADX WARN: Code duplicated, block: B:103:0x021b  */
    /* JADX WARN: Code duplicated, block: B:104:0x021f  */
    /* JADX WARN: Code duplicated, block: B:106:0x0229  */
    /* JADX WARN: Code duplicated, block: B:107:0x022f  */
    /* JADX WARN: Code duplicated, block: B:111:0x0245 A[PHI: r18
      0x0245: PHI (r18v2 java.lang.String) = (r18v0 java.lang.String), (r18v3 java.lang.String) binds: [B:98:0x01d5, B:110:0x0243] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:114:0x0249 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:115:0x024b  */
    /* JADX WARN: Code duplicated, block: B:116:0x0252  */
    /* JADX WARN: Code duplicated, block: B:119:0x025b  */
    /* JADX WARN: Code duplicated, block: B:120:0x0260  */
    /* JADX WARN: Code duplicated, block: B:125:0x0282  */
    /* JADX WARN: Code duplicated, block: B:128:0x0288  */
    /* JADX WARN: Code duplicated, block: B:130:0x028e  */
    /* JADX WARN: Code duplicated, block: B:137:0x02b9  */
    /* JADX WARN: Code duplicated, block: B:138:0x02bf  */
    /* JADX WARN: Code duplicated, block: B:140:0x02d1  */
    /* JADX WARN: Code duplicated, block: B:141:0x02d3  */
    /* JADX WARN: Code duplicated, block: B:143:0x02d6  */
    /* JADX WARN: Code duplicated, block: B:144:0x02d8  */
    /* JADX WARN: Code duplicated, block: B:156:0x0323  */
    /* JADX WARN: Code duplicated, block: B:162:0x033e  */
    /* JADX WARN: Code duplicated, block: B:163:0x0344  */
    /* JADX WARN: Code duplicated, block: B:165:0x0356 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:168:0x0364  */
    /* JADX WARN: Code duplicated, block: B:174:0x0392  */
    /* JADX WARN: Code duplicated, block: B:185:0x0298 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:86:0x01a4  */
    /* JADX WARN: Code duplicated, block: B:88:0x01b4  */
    /* JADX WARN: Code duplicated, block: B:89:0x01b6  */
    /* JADX WARN: Code duplicated, block: B:91:0x01b9  */
    /* JADX WARN: Code duplicated, block: B:92:0x01bb  */
    /* JADX WARN: Code duplicated, block: B:96:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:98:0x01d5  */
    /* JADX WARN: Instruction removed from duplicated block: B:168:0x0364, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:174:0x0392, please report this as an issue */
    public final void l(boolean z2) throws JSONException {
        Bitmap bitmap;
        Bitmap bitmapA;
        String str;
        Bitmap bitmapA2;
        Bitmap bitmap2;
        Bitmap bitmap3;
        int i6;
        int i10;
        Bitmap bitmapJ;
        Rect rect;
        Method declaredMethod;
        boolean z3;
        int i11;
        boolean z9;
        int i12;
        Bundle bundleA;
        t tVar;
        t tVar2;
        String str2;
        HashMap map;
        Rect rect2;
        Rect rect3;
        String string;
        JSONArray jSONArray;
        int length;
        int i13;
        Rect rect4;
        int width;
        boolean z10 = this.f14176y;
        LinkedHashMap linkedHashMap = this.f14168p;
        Bitmap bitmapI = null;
        if (z10) {
            int iC = c() % GestureMotionDetector.DEGREE_180;
            if (!z2) {
                n(iC);
                return;
            }
            Bitmap bitmap4 = (Bitmap) linkedHashMap.get(Integer.valueOf(iC));
            if (bitmap4 == null) {
                Bitmap bitmap5 = this.f14170r;
                if (bitmap5 != null) {
                    BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(this), null, null, new m(this, iC, null), 3, null);
                    int i14 = this.w;
                    bitmapI = i(bitmap5, (i14 == 0 || i14 == 180) ? c() + this.w : c() + this.w + GestureMotionDetector.DEGREE_180, true);
                }
            } else {
                bitmapI = bitmap4;
            }
            this.f14170r = bitmapI;
            return;
        }
        int iC2 = c();
        this.f14169q = iC2;
        Bitmap bitmap6 = (Bitmap) linkedHashMap.get(Integer.valueOf(iC2));
        this.f14170r = bitmap6;
        if (bitmap6 == null) {
            LinkedHashMap linkedHashMap2 = this.f14167o;
            if (((Rect) linkedHashMap2.get(Integer.valueOf(this.f14169q))) == null) {
                linkedHashMap2.put(Integer.valueOf(this.f14169q), d());
            }
            LogTagBuildersKt.info(this, "Started collecting cached blur bitmap!");
            Context context = this.f14159e;
            Object systemService = context.getSystemService("wallpaper");
            gi.k.k(systemService, "null cannot be cast to non-null type android.app.WallpaperManager");
            WallpaperManager wallpaperManager = (WallpaperManager) systemService;
            int i15 = this.f14169q / 1000;
            DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
            Drawable drawableSemGetDrawable = wallpaperManager.semGetDrawable(i15 == companion.getDISPLAY_MAIN().getValue() ? 5 : 17);
            if (drawableSemGetDrawable instanceof BitmapDrawable) {
                bitmap = ((BitmapDrawable) drawableSemGetDrawable).getBitmap();
            } else {
                LogTagBuildersKt.info(this, "getWallpaperBitmapDrawable is null");
                bitmap = null;
            }
            if (bitmap == null || bitmap.isRecycled() || bitmap.getWidth() <= 0 || bitmap.getHeight() <= 0) {
                LogTagBuildersKt.info(this, "requestWallpaper: getWallpaperBitmap() is failed");
            } else {
                Rect rect5 = (Rect) linkedHashMap2.get(Integer.valueOf(this.f14169q));
                String str3 = " x ";
                if (rect5 == null) {
                    str = " x ";
                    bitmapA2 = null;
                } else {
                    int iWidth = rect5.width();
                    int iHeight = rect5.height();
                    int iC3 = c();
                    LogTagBuildersKt.info(this, "cropBitmap: Screensize = " + iWidth + " x " + iHeight);
                    if (Settings.System.semGetIntForUser(context.getContentResolver(), "android.wallpaper.settings_systemui_transparency", 1, UserHandleWrapper.INSTANCE.getMyUserId()) != 0 || iC3 == 0) {
                        str = " x ";
                        Bitmap bitmapI2 = i(bitmap, this.f14169q, false);
                        bitmapA2 = bitmapI2 != null ? a(bitmapI2, iWidth, iHeight) : null;
                    } else {
                        int i16 = this.f14169q;
                        u uVar = u.f14200e;
                        int i17 = i16 / 1000 == companion.getDISPLAY_MAIN().getValue() ? 5 : 17;
                        try {
                            v.f14201e.getClass();
                            ParcelFileDescriptor parcelFileDescriptorB = v.b(context, i17);
                            if (parcelFileDescriptorB != null) {
                                FileInputStream fileInputStream = new FileInputStream(parcelFileDescriptorB.getFileDescriptor());
                                bitmap2 = bitmap;
                                try {
                                    try {
                                        int statSize = (int) parcelFileDescriptorB.getStatSize();
                                        byte[] bArr = new byte[statSize];
                                        fileInputStream.read(bArr);
                                        if (statSize == 0) {
                                            k9.c.l(fileInputStream, null);
                                        } else {
                                            Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArr, 0, statSize);
                                            k9.c.l(fileInputStream, null);
                                            bitmap3 = bitmapDecodeByteArray;
                                        }
                                    } catch (Exception e3) {
                                        e = e3;
                                        LogTagBuildersKt.warn(uVar, "Error occurred while Settings dump : " + e);
                                        bitmap3 = null;
                                        if (bitmap3 != null) {
                                            if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                                z9 = true;
                                            } else {
                                                z9 = false;
                                            }
                                            if (z9) {
                                                i12 = 5;
                                            } else {
                                                i12 = 17;
                                            }
                                            v.f14201e.getClass();
                                            bundleA = v.a(context, i12);
                                            tVar = t.PORT;
                                            tVar2 = t.LAND;
                                            if (bundleA == null) {
                                                str2 = " x ";
                                                map = null;
                                            } else {
                                                jSONArray = new JSONArray(string);
                                                map = new HashMap();
                                                length = jSONArray.length();
                                                i13 = 0;
                                                while (i13 < length) {
                                                    JSONObject jSONObject = jSONArray.getJSONObject(i13);
                                                    String str4 = str3;
                                                    JSONArray jSONArray2 = jSONArray;
                                                    int i18 = length;
                                                    rect4 = new Rect(jSONObject.getInt("left"), jSONObject.getInt("top"), jSONObject.getInt("right"), jSONObject.getInt("bottom"));
                                                    if (rect4.width() > rect4.height()) {
                                                        map.put(tVar2, rect4);
                                                    } else if (rect4.width() == rect4.height()) {
                                                        map.put(t.SQUARE, rect4);
                                                    } else {
                                                        map.put(tVar, rect4);
                                                    }
                                                    i13++;
                                                    str3 = str4;
                                                    jSONArray = jSONArray2;
                                                    length = i18;
                                                }
                                                str2 = str3;
                                                if (map.isEmpty()) {
                                                    map = null;
                                                }
                                            }
                                            if (map != null) {
                                                if (iWidth > iHeight) {
                                                    rect2 = (Rect) map.get(tVar2);
                                                } else {
                                                    rect2 = (Rect) map.get(tVar);
                                                }
                                                rect3 = rect2;
                                                if (rect3 == null) {
                                                    i6 = iHeight;
                                                    i10 = iWidth;
                                                    str = str2;
                                                } else {
                                                    i6 = iHeight;
                                                    i10 = iWidth;
                                                    str = str2;
                                                    try {
                                                        bitmapJ = j(rect3, bitmap3, iWidth, i6, i16);
                                                    } catch (Exception e10) {
                                                        LogTagBuildersKt.warn(this, "Error while cropIntelligentBitmap : " + e10);
                                                        bitmapJ = null;
                                                    }
                                                }
                                            } else {
                                                i6 = iHeight;
                                                i10 = iWidth;
                                                str = str2;
                                            }
                                            if (bitmapJ != null) {
                                                bitmapA2 = bitmapJ;
                                            } else if (bitmap2.getWidth() == i10) {
                                                try {
                                                    Class<?> cls = Class.forName("android.app.WallpaperManager");
                                                    Class cls2 = Integer.TYPE;
                                                    gi.k.l(cls2, "TYPE");
                                                    try {
                                                        declaredMethod = cls.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls2}, 1));
                                                        if (declaredMethod == null) {
                                                            LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                                                        } else {
                                                            Object[] objArr = new Object[1];
                                                            if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                                                z3 = true;
                                                            } else {
                                                                z3 = false;
                                                            }
                                                            if (z3) {
                                                                i11 = 5;
                                                            } else {
                                                                i11 = 17;
                                                            }
                                                            objArr[0] = Integer.valueOf(i11);
                                                            try {
                                                                LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                                                Object objInvoke = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr, 1));
                                                                gi.k.k(objInvoke, "null cannot be cast to non-null type android.graphics.Rect");
                                                                rect = (Rect) objInvoke;
                                                            } catch (Exception e11) {
                                                                LogTagBuildersKt.info(this, String.valueOf(e11));
                                                                rect = null;
                                                            }
                                                            bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                                        }
                                                    } catch (NoSuchMethodException e12) {
                                                        LogTagBuildersKt.info(this, String.valueOf(e12));
                                                    }
                                                } catch (ClassNotFoundException e13) {
                                                    LogTagBuildersKt.info(this, String.valueOf(e13));
                                                }
                                                rect = null;
                                                bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                            } else {
                                                Class<?> cls3 = Class.forName("android.app.WallpaperManager");
                                                Class cls4 = Integer.TYPE;
                                                gi.k.l(cls4, "TYPE");
                                                declaredMethod = cls3.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls4}, 1));
                                                if (declaredMethod == null) {
                                                    LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                                                } else {
                                                    Object[] objArr2 = new Object[1];
                                                    if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                                        z3 = true;
                                                    } else {
                                                        z3 = false;
                                                    }
                                                    if (z3) {
                                                        i11 = 5;
                                                    } else {
                                                        i11 = 17;
                                                    }
                                                    objArr2[0] = Integer.valueOf(i11);
                                                    LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                                    Object objInvoke2 = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr2, 1));
                                                    gi.k.k(objInvoke2, "null cannot be cast to non-null type android.graphics.Rect");
                                                    rect = (Rect) objInvoke2;
                                                    bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                                }
                                                rect = null;
                                                bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                            }
                                            if (bitmapA2 == null) {
                                                LogTagBuildersKt.info(this, "croppedBitmap is null?");
                                                bitmapA = null;
                                            } else {
                                                p pVar = new p(context);
                                                width = bitmapA2.getWidth() / 5;
                                                int height = bitmapA2.getHeight() / 5;
                                                if (width > 0) {
                                                    LogTagBuildersKt.info(this, "resizeBitmap: bitmap width or height is invalid," + bitmapA2.getWidth() + str + bitmapA2.getHeight());
                                                } else {
                                                    LogTagBuildersKt.info(this, "resizeBitmap: bitmap width or height is invalid," + bitmapA2.getWidth() + str + bitmapA2.getHeight());
                                                }
                                                bitmapA = pVar.a(bitmapA2);
                                            }
                                            this.f14170r = bitmapA;
                                            if (bitmapA != null) {
                                                linkedHashMap.put(Integer.valueOf(this.f14169q), bitmapA);
                                                LogTagBuildersKt.info(this, "updateBlurWallpaperBitmap bitmap width = " + bitmapA.getWidth() + ", height =  " + bitmapA.getHeight());
                                            }
                                            LogTagBuildersKt.info(this, "Wallpaper rotate end");
                                        }
                                        i6 = iHeight;
                                        i10 = iWidth;
                                        str = " x ";
                                        bitmapJ = null;
                                        if (bitmapJ != null) {
                                            bitmapA2 = bitmapJ;
                                        } else if (bitmap2.getWidth() == i10) {
                                            Class<?> cls5 = Class.forName("android.app.WallpaperManager");
                                            Class cls6 = Integer.TYPE;
                                            gi.k.l(cls6, "TYPE");
                                            declaredMethod = cls5.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls6}, 1));
                                            if (declaredMethod == null) {
                                                LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                                            } else {
                                                Object[] objArr3 = new Object[1];
                                                if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                                    z3 = true;
                                                } else {
                                                    z3 = false;
                                                }
                                                if (z3) {
                                                    i11 = 5;
                                                } else {
                                                    i11 = 17;
                                                }
                                                objArr3[0] = Integer.valueOf(i11);
                                                LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                                Object objInvoke3 = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr3, 1));
                                                gi.k.k(objInvoke3, "null cannot be cast to non-null type android.graphics.Rect");
                                                rect = (Rect) objInvoke3;
                                                bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                            }
                                            rect = null;
                                            bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                        } else {
                                            Class<?> cls7 = Class.forName("android.app.WallpaperManager");
                                            Class cls8 = Integer.TYPE;
                                            gi.k.l(cls8, "TYPE");
                                            declaredMethod = cls7.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls8}, 1));
                                            if (declaredMethod == null) {
                                                LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                                            } else {
                                                Object[] objArr4 = new Object[1];
                                                if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                                    z3 = true;
                                                } else {
                                                    z3 = false;
                                                }
                                                if (z3) {
                                                    i11 = 5;
                                                } else {
                                                    i11 = 17;
                                                }
                                                objArr4[0] = Integer.valueOf(i11);
                                                LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                                Object objInvoke4 = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr4, 1));
                                                gi.k.k(objInvoke4, "null cannot be cast to non-null type android.graphics.Rect");
                                                rect = (Rect) objInvoke4;
                                                bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                            }
                                            rect = null;
                                            bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                        }
                                        if (bitmapA2 == null) {
                                            LogTagBuildersKt.info(this, "croppedBitmap is null?");
                                            bitmapA = null;
                                        } else {
                                            p pVar2 = new p(context);
                                            width = bitmapA2.getWidth() / 5;
                                            int height2 = bitmapA2.getHeight() / 5;
                                            if (width > 0) {
                                                LogTagBuildersKt.info(this, "resizeBitmap: bitmap width or height is invalid," + bitmapA2.getWidth() + str + bitmapA2.getHeight());
                                            } else {
                                                LogTagBuildersKt.info(this, "resizeBitmap: bitmap width or height is invalid," + bitmapA2.getWidth() + str + bitmapA2.getHeight());
                                            }
                                            bitmapA = pVar2.a(bitmapA2);
                                        }
                                        this.f14170r = bitmapA;
                                        if (bitmapA != null) {
                                            linkedHashMap.put(Integer.valueOf(this.f14169q), bitmapA);
                                            LogTagBuildersKt.info(this, "updateBlurWallpaperBitmap bitmap width = " + bitmapA.getWidth() + ", height =  " + bitmapA.getHeight());
                                        }
                                        LogTagBuildersKt.info(this, "Wallpaper rotate end");
                                    }
                                    if (bitmap3 != null) {
                                        if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                            z9 = true;
                                        } else {
                                            z9 = false;
                                        }
                                        if (z9) {
                                            i12 = 5;
                                        } else {
                                            i12 = 17;
                                        }
                                        v.f14201e.getClass();
                                        bundleA = v.a(context, i12);
                                        tVar = t.PORT;
                                        tVar2 = t.LAND;
                                        if (bundleA == null && (string = bundleA.getString("cropHints", null)) != null) {
                                            jSONArray = new JSONArray(string);
                                            map = new HashMap();
                                            length = jSONArray.length();
                                            i13 = 0;
                                            while (i13 < length) {
                                                JSONObject jSONObject2 = jSONArray.getJSONObject(i13);
                                                String str5 = str3;
                                                JSONArray jSONArray3 = jSONArray;
                                                int i19 = length;
                                                rect4 = new Rect(jSONObject2.getInt("left"), jSONObject2.getInt("top"), jSONObject2.getInt("right"), jSONObject2.getInt("bottom"));
                                                if (rect4.width() > rect4.height()) {
                                                    map.put(tVar2, rect4);
                                                } else if (rect4.width() == rect4.height()) {
                                                    map.put(t.SQUARE, rect4);
                                                } else {
                                                    map.put(tVar, rect4);
                                                }
                                                i13++;
                                                str3 = str5;
                                                jSONArray = jSONArray3;
                                                length = i19;
                                            }
                                            str2 = str3;
                                            if (map.isEmpty()) {
                                            }
                                            if (map != null) {
                                                if (iWidth > iHeight) {
                                                    rect2 = (Rect) map.get(tVar2);
                                                } else {
                                                    rect2 = (Rect) map.get(tVar);
                                                }
                                                rect3 = rect2;
                                                if (rect3 == null) {
                                                    i6 = iHeight;
                                                    i10 = iWidth;
                                                    str = str2;
                                                } else {
                                                    i6 = iHeight;
                                                    i10 = iWidth;
                                                    str = str2;
                                                    bitmapJ = j(rect3, bitmap3, iWidth, i6, i16);
                                                }
                                            } else {
                                                i6 = iHeight;
                                                i10 = iWidth;
                                                str = str2;
                                            }
                                            if (bitmapJ != null) {
                                                bitmapA2 = bitmapJ;
                                            } else if (bitmap2.getWidth() == i10 || bitmap2.getHeight() != i6) {
                                                Class<?> cls9 = Class.forName("android.app.WallpaperManager");
                                                Class cls10 = Integer.TYPE;
                                                gi.k.l(cls10, "TYPE");
                                                declaredMethod = cls9.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls10}, 1));
                                                if (declaredMethod == null) {
                                                    LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                                                } else {
                                                    Object[] objArr5 = new Object[1];
                                                    if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                                        z3 = true;
                                                    } else {
                                                        z3 = false;
                                                    }
                                                    if (z3) {
                                                        i11 = 5;
                                                    } else {
                                                        i11 = 17;
                                                    }
                                                    objArr5[0] = Integer.valueOf(i11);
                                                    LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                                    Object objInvoke5 = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr5, 1));
                                                    gi.k.k(objInvoke5, "null cannot be cast to non-null type android.graphics.Rect");
                                                    rect = (Rect) objInvoke5;
                                                    bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                                }
                                                rect = null;
                                                bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                            } else {
                                                bitmapA2 = bitmap2;
                                            }
                                        } else {
                                            str2 = " x ";
                                        }
                                        map = null;
                                        if (map != null) {
                                            if (iWidth > iHeight) {
                                                rect2 = (Rect) map.get(tVar2);
                                            } else {
                                                rect2 = (Rect) map.get(tVar);
                                            }
                                            rect3 = rect2;
                                            if (rect3 == null) {
                                                i6 = iHeight;
                                                i10 = iWidth;
                                                str = str2;
                                            } else {
                                                i6 = iHeight;
                                                i10 = iWidth;
                                                str = str2;
                                                bitmapJ = j(rect3, bitmap3, iWidth, i6, i16);
                                            }
                                        } else {
                                            i6 = iHeight;
                                            i10 = iWidth;
                                            str = str2;
                                        }
                                        if (bitmapJ != null) {
                                            bitmapA2 = bitmapJ;
                                        } else if (bitmap2.getWidth() == i10) {
                                            Class<?> cls11 = Class.forName("android.app.WallpaperManager");
                                            Class cls12 = Integer.TYPE;
                                            gi.k.l(cls12, "TYPE");
                                            declaredMethod = cls11.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls12}, 1));
                                            if (declaredMethod == null) {
                                                LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                                            } else {
                                                Object[] objArr6 = new Object[1];
                                                if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                                    z3 = true;
                                                } else {
                                                    z3 = false;
                                                }
                                                if (z3) {
                                                    i11 = 5;
                                                } else {
                                                    i11 = 17;
                                                }
                                                objArr6[0] = Integer.valueOf(i11);
                                                LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                                Object objInvoke6 = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr6, 1));
                                                gi.k.k(objInvoke6, "null cannot be cast to non-null type android.graphics.Rect");
                                                rect = (Rect) objInvoke6;
                                                bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                            }
                                            rect = null;
                                            bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                        } else {
                                            Class<?> cls13 = Class.forName("android.app.WallpaperManager");
                                            Class cls14 = Integer.TYPE;
                                            gi.k.l(cls14, "TYPE");
                                            declaredMethod = cls13.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls14}, 1));
                                            if (declaredMethod == null) {
                                                LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                                            } else {
                                                Object[] objArr7 = new Object[1];
                                                if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                                    z3 = true;
                                                } else {
                                                    z3 = false;
                                                }
                                                if (z3) {
                                                    i11 = 5;
                                                } else {
                                                    i11 = 17;
                                                }
                                                objArr7[0] = Integer.valueOf(i11);
                                                LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                                Object objInvoke7 = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr7, 1));
                                                gi.k.k(objInvoke7, "null cannot be cast to non-null type android.graphics.Rect");
                                                rect = (Rect) objInvoke7;
                                                bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                            }
                                            rect = null;
                                            bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                        }
                                    } else {
                                        i6 = iHeight;
                                        i10 = iWidth;
                                        str = " x ";
                                    }
                                    bitmapJ = null;
                                    if (bitmapJ != null) {
                                        bitmapA2 = bitmapJ;
                                    } else if (bitmap2.getWidth() == i10) {
                                        Class<?> cls15 = Class.forName("android.app.WallpaperManager");
                                        Class cls16 = Integer.TYPE;
                                        gi.k.l(cls16, "TYPE");
                                        declaredMethod = cls15.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls16}, 1));
                                        if (declaredMethod == null) {
                                            LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                                        } else {
                                            Object[] objArr8 = new Object[1];
                                            if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                                z3 = true;
                                            } else {
                                                z3 = false;
                                            }
                                            if (z3) {
                                                i11 = 5;
                                            } else {
                                                i11 = 17;
                                            }
                                            objArr8[0] = Integer.valueOf(i11);
                                            LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                            Object objInvoke8 = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr8, 1));
                                            gi.k.k(objInvoke8, "null cannot be cast to non-null type android.graphics.Rect");
                                            rect = (Rect) objInvoke8;
                                            bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                        }
                                        rect = null;
                                        bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                    } else {
                                        Class<?> cls17 = Class.forName("android.app.WallpaperManager");
                                        Class cls18 = Integer.TYPE;
                                        gi.k.l(cls18, "TYPE");
                                        declaredMethod = cls17.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls18}, 1));
                                        if (declaredMethod == null) {
                                            LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                                        } else {
                                            Object[] objArr9 = new Object[1];
                                            if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                                z3 = true;
                                            } else {
                                                z3 = false;
                                            }
                                            if (z3) {
                                                i11 = 5;
                                            } else {
                                                i11 = 17;
                                            }
                                            objArr9[0] = Integer.valueOf(i11);
                                            LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                            Object objInvoke9 = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr9, 1));
                                            gi.k.k(objInvoke9, "null cannot be cast to non-null type android.graphics.Rect");
                                            rect = (Rect) objInvoke9;
                                            bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                        }
                                        rect = null;
                                        bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                    }
                                } catch (Throwable th2) {
                                    try {
                                        throw th2;
                                    } catch (Throwable th3) {
                                        k9.c.l(fileInputStream, th2);
                                        throw th3;
                                    }
                                }
                            } else {
                                bitmap2 = bitmap;
                            }
                        } catch (Exception e14) {
                            e = e14;
                            bitmap2 = bitmap;
                        }
                        bitmap3 = null;
                        if (bitmap3 != null) {
                            if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                z9 = true;
                            } else {
                                z9 = false;
                            }
                            if (z9) {
                                i12 = 5;
                            } else {
                                i12 = 17;
                            }
                            v.f14201e.getClass();
                            bundleA = v.a(context, i12);
                            tVar = t.PORT;
                            tVar2 = t.LAND;
                            if (bundleA == null) {
                                str2 = " x ";
                                map = null;
                            } else {
                                jSONArray = new JSONArray(string);
                                map = new HashMap();
                                length = jSONArray.length();
                                i13 = 0;
                                while (i13 < length) {
                                    JSONObject jSONObject3 = jSONArray.getJSONObject(i13);
                                    String str6 = str3;
                                    JSONArray jSONArray4 = jSONArray;
                                    int i110 = length;
                                    rect4 = new Rect(jSONObject3.getInt("left"), jSONObject3.getInt("top"), jSONObject3.getInt("right"), jSONObject3.getInt("bottom"));
                                    if (rect4.width() > rect4.height()) {
                                        map.put(tVar2, rect4);
                                    } else if (rect4.width() == rect4.height()) {
                                        map.put(t.SQUARE, rect4);
                                    } else {
                                        map.put(tVar, rect4);
                                    }
                                    i13++;
                                    str3 = str6;
                                    jSONArray = jSONArray4;
                                    length = i110;
                                }
                                str2 = str3;
                                if (map.isEmpty()) {
                                    map = null;
                                }
                            }
                            if (map != null) {
                                if (iWidth > iHeight) {
                                    rect2 = (Rect) map.get(tVar2);
                                } else {
                                    rect2 = (Rect) map.get(tVar);
                                }
                                rect3 = rect2;
                                if (rect3 == null) {
                                    i6 = iHeight;
                                    i10 = iWidth;
                                    str = str2;
                                } else {
                                    i6 = iHeight;
                                    i10 = iWidth;
                                    str = str2;
                                    bitmapJ = j(rect3, bitmap3, iWidth, i6, i16);
                                }
                            } else {
                                i6 = iHeight;
                                i10 = iWidth;
                                str = str2;
                            }
                            if (bitmapJ != null) {
                                bitmapA2 = bitmapJ;
                            } else if (bitmap2.getWidth() == i10) {
                                Class<?> cls19 = Class.forName("android.app.WallpaperManager");
                                Class cls110 = Integer.TYPE;
                                gi.k.l(cls110, "TYPE");
                                declaredMethod = cls19.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls110}, 1));
                                if (declaredMethod == null) {
                                    LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                                } else {
                                    Object[] objArr10 = new Object[1];
                                    if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                        z3 = true;
                                    } else {
                                        z3 = false;
                                    }
                                    if (z3) {
                                        i11 = 5;
                                    } else {
                                        i11 = 17;
                                    }
                                    objArr10[0] = Integer.valueOf(i11);
                                    LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                    Object objInvoke10 = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr10, 1));
                                    gi.k.k(objInvoke10, "null cannot be cast to non-null type android.graphics.Rect");
                                    rect = (Rect) objInvoke10;
                                    bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                }
                                rect = null;
                                bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                            } else {
                                Class<?> cls111 = Class.forName("android.app.WallpaperManager");
                                Class cls112 = Integer.TYPE;
                                gi.k.l(cls112, "TYPE");
                                declaredMethod = cls111.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls112}, 1));
                                if (declaredMethod == null) {
                                    LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                                } else {
                                    Object[] objArr11 = new Object[1];
                                    if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                        z3 = true;
                                    } else {
                                        z3 = false;
                                    }
                                    if (z3) {
                                        i11 = 5;
                                    } else {
                                        i11 = 17;
                                    }
                                    objArr11[0] = Integer.valueOf(i11);
                                    LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                    Object objInvoke11 = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr11, 1));
                                    gi.k.k(objInvoke11, "null cannot be cast to non-null type android.graphics.Rect");
                                    rect = (Rect) objInvoke11;
                                    bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                                }
                                rect = null;
                                bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                            }
                        } else {
                            i6 = iHeight;
                            i10 = iWidth;
                            str = " x ";
                        }
                        bitmapJ = null;
                        if (bitmapJ != null) {
                            bitmapA2 = bitmapJ;
                        } else if (bitmap2.getWidth() == i10) {
                            Class<?> cls113 = Class.forName("android.app.WallpaperManager");
                            Class cls114 = Integer.TYPE;
                            gi.k.l(cls114, "TYPE");
                            declaredMethod = cls113.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls114}, 1));
                            if (declaredMethod == null) {
                                LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                            } else {
                                Object[] objArr12 = new Object[1];
                                if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                    z3 = true;
                                } else {
                                    z3 = false;
                                }
                                if (z3) {
                                    i11 = 5;
                                } else {
                                    i11 = 17;
                                }
                                objArr12[0] = Integer.valueOf(i11);
                                LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                Object objInvoke12 = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr12, 1));
                                gi.k.k(objInvoke12, "null cannot be cast to non-null type android.graphics.Rect");
                                rect = (Rect) objInvoke12;
                                bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                            }
                            rect = null;
                            bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                        } else {
                            Class<?> cls115 = Class.forName("android.app.WallpaperManager");
                            Class cls116 = Integer.TYPE;
                            gi.k.l(cls116, "TYPE");
                            declaredMethod = cls115.getDeclaredMethod("semGetSmartCropRect", (Class[]) Arrays.copyOf(new Class[]{cls116}, 1));
                            if (declaredMethod == null) {
                                LogTagBuildersKt.info(this, "getSmartCropRect: semGetSmartCropRect() method is null");
                            } else {
                                Object[] objArr13 = new Object[1];
                                if (this.f14169q / 1000 == DeviceStatusSource.Companion.getDISPLAY_MAIN().getValue()) {
                                    z3 = true;
                                } else {
                                    z3 = false;
                                }
                                if (z3) {
                                    i11 = 5;
                                } else {
                                    i11 = 17;
                                }
                                objArr13[0] = Integer.valueOf(i11);
                                LogTagBuildersKt.info(this, "getSmartCropRect: invoke semGetSmartCropRect method");
                                Object objInvoke13 = declaredMethod.invoke(WallpaperManager.getInstance(context), Arrays.copyOf(objArr13, 1));
                                gi.k.k(objInvoke13, "null cannot be cast to non-null type android.graphics.Rect");
                                rect = (Rect) objInvoke13;
                                bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                            }
                            rect = null;
                            bitmapA2 = j(rect, bitmap2, i10, i6, i16);
                        }
                    }
                }
                if (bitmapA2 == null) {
                    LogTagBuildersKt.info(this, "croppedBitmap is null?");
                } else {
                    p pVar3 = new p(context);
                    width = bitmapA2.getWidth() / 5;
                    int height3 = bitmapA2.getHeight() / 5;
                    if (width > 0 || height3 <= 0) {
                        LogTagBuildersKt.info(this, "resizeBitmap: bitmap width or height is invalid," + bitmapA2.getWidth() + str + bitmapA2.getHeight());
                    } else {
                        bitmapA2 = Bitmap.createScaledBitmap(bitmapA2, width, height3, false);
                        gi.k.l(bitmapA2, "createScaledBitmap(cropp…ap, width, height, false)");
                    }
                    bitmapA = pVar3.a(bitmapA2);
                }
                this.f14170r = bitmapA;
                if (bitmapA != null) {
                    linkedHashMap.put(Integer.valueOf(this.f14169q), bitmapA);
                    LogTagBuildersKt.info(this, "updateBlurWallpaperBitmap bitmap width = " + bitmapA.getWidth() + ", height =  " + bitmapA.getHeight());
                }
            }
            bitmapA = null;
            this.f14170r = bitmapA;
            if (bitmapA != null) {
                linkedHashMap.put(Integer.valueOf(this.f14169q), bitmapA);
                LogTagBuildersKt.info(this, "updateBlurWallpaperBitmap bitmap width = " + bitmapA.getWidth() + ", height =  " + bitmapA.getHeight());
            }
        }
        LogTagBuildersKt.info(this, "Wallpaper rotate end");
    }

    /* JADX WARN: Code duplicated, block: B:26:0x004d  */
    /* JADX WARN: Code duplicated, block: B:28:0x005b  */
    /* JADX WARN: Instruction removed from duplicated block: B:28:0x005b, please report this as an issue */
    public final void m(float f10, int i6) {
        j jVar;
        StateFlow stateFlow;
        if (!(f10 == 0.0f)) {
            k();
        }
        TransitionUtils.Companion companion = TransitionUtils.Companion;
        float fBoundToRange = companion.boundToRange(f10, 0.0f, 1.0f);
        boolean z2 = this.f14172t == f10;
        LinkedHashMap linkedHashMap = this.f14163k;
        if (z2) {
            j jVar2 = (j) linkedHashMap.get(Integer.valueOf(i6));
            Float f11 = (jVar2 == null || (stateFlow = jVar2.f14151h) == null) ? null : (Float) stateFlow.getValue();
            if (!(f11 != null && fBoundToRange == f11.floatValue())) {
                this.f14172t = f10;
                jVar = (j) linkedHashMap.get(Integer.valueOf(i6));
                if (jVar != null) {
                    LogTagBuildersKt.info(jVar, "setAlpha: " + fBoundToRange);
                    jVar.f14150e.setValue(Float.valueOf(fBoundToRange));
                }
            }
        } else {
            this.f14172t = f10;
            jVar = (j) linkedHashMap.get(Integer.valueOf(i6));
            if (jVar != null) {
                LogTagBuildersKt.info(jVar, "setAlpha: " + fBoundToRange);
                jVar.f14150e.setValue(Float.valueOf(fBoundToRange));
            }
        }
        BackgroundUtils backgroundUtils = this.backgroundUtils;
        if (backgroundUtils == null) {
            gi.k.Z("backgroundUtils");
            throw null;
        }
        if (backgroundUtils.isReduceTransparencyEnabled()) {
            this.f14172t = 0.0f;
            j jVar3 = (j) linkedHashMap.get(Integer.valueOf(i6));
            if (jVar3 != null) {
                float fBoundToRange2 = companion.boundToRange(0.0f, 0.0f, 1.0f);
                LogTagBuildersKt.info(jVar3, "setAlpha: " + fBoundToRange2);
                jVar3.f14150e.setValue(Float.valueOf(fBoundToRange2));
            }
        }
    }

    public final void n(int i6) {
        LogTagBuildersKt.info(this, "takeScreenshot()");
        Rect rectD = d();
        Context context = this.f14159e;
        Display display = context.getDisplay();
        int displayId = display != null ? display.getDisplayId() : 0;
        Display display2 = context.getDisplay();
        int rotation = display2 != null ? display2.getRotation() : 0;
        Rect rect = new Rect(0, rectD.right / 5, 0, rectD.bottom / 5);
        BackgroundUtils backgroundUtils = this.backgroundUtils;
        if (backgroundUtils == null) {
            gi.k.Z("backgroundUtils");
            throw null;
        }
        Bitmap bitmapTakeScreenshot = backgroundUtils.takeScreenshot(displayId, 2013, true, rect, rectD.right / 5, rectD.bottom / 5, false, rotation, true);
        this.f14170r = bitmapTakeScreenshot;
        if (bitmapTakeScreenshot != null) {
            this.f14168p.put(Integer.valueOf(i6), bitmapTakeScreenshot);
        }
    }

    /* JADX WARN: Code duplicated, block: B:52:0x00bf  */
    public final void o(boolean z2, boolean z3) {
        boolean z9;
        if (!e()) {
            this.f14174v = true;
            LogTagBuildersKt.info(this, "updateWallpaperBlur() launcher has been paused");
            return;
        }
        boolean z10 = this.f14173u;
        boolean z11 = this.f14174v;
        String str = this.f14170r == null ? "null" : "nonNull";
        boolean z12 = this.w != c();
        boolean z13 = this.f14175x;
        DeviceStatusSource deviceStatusSource = this.deviceStatusSource;
        if (deviceStatusSource == null) {
            gi.k.Z("deviceStatusSource");
            throw null;
        }
        DisplayType currentDisplay = deviceStatusSource.getCurrentDisplay();
        DeviceStatusSource.Companion companion = DeviceStatusSource.Companion;
        boolean z14 = z13 != (currentDisplay != companion.getDISPLAY_MAIN());
        boolean z15 = this.f14176y;
        StringBuilder sb2 = new StringBuilder("shouldUpdateWallpaperBlur : needToUpdateWallpaper = ");
        sb2.append(z2);
        sb2.append(", wallpaperChanged = ");
        sb2.append(z10);
        sb2.append(", wallpaperDrawCompleted = ");
        sb2.append(z11);
        sb2.append(", mCapture = ");
        sb2.append(str);
        sb2.append(", isOrientationChanged() = ");
        i4.e.v(sb2, z12, ", isDisplayChanged() = ", z14, ", isLiveWallpaper = ");
        sb2.append(z15);
        LogTagBuildersKt.info(this, sb2.toString());
        if (z2 || this.f14173u || this.f14174v || this.f14170r == null) {
            z9 = true;
        } else {
            if (this.w != c()) {
                z9 = true;
            } else {
                boolean z16 = this.f14175x;
                DeviceStatusSource deviceStatusSource2 = this.deviceStatusSource;
                if (deviceStatusSource2 == null) {
                    gi.k.Z("deviceStatusSource");
                    throw null;
                }
                if ((z16 != (deviceStatusSource2.getCurrentDisplay() != companion.getDISPLAY_MAIN())) || this.f14176y) {
                    z9 = true;
                } else {
                    z9 = false;
                }
            }
        }
        if (!z9) {
            LogTagBuildersKt.info(this, "updateWallpaperBlur() already captured");
            return;
        }
        LogTagBuildersKt.info(this, "updateWallpaperBlur() needTakeScreenshot : " + z2);
        Trace.beginSection("Blur Bitmap");
        try {
            l(z3);
            Trace.endSection();
            this.f14171s = true;
            this.f14173u = false;
            this.f14174v = false;
            this.w = c();
            DeviceStatusSource deviceStatusSource3 = this.deviceStatusSource;
            if (deviceStatusSource3 != null) {
                this.f14175x = deviceStatusSource3.getCurrentDisplay() != companion.getDISPLAY_MAIN();
            } else {
                gi.k.Z("deviceStatusSource");
                throw null;
            }
        } catch (Throwable th2) {
            Trace.endSection();
            throw th2;
        }
    }
}
