package android.support.v4.media;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Paint;
import android.os.Debug;
import android.os.Environment;
import android.os.StatFs;
import com.google.android.material.datepicker.MaterialCalendar;
import com.sec.android.app.launcher.R;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Object f624a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Object f625b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f626c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Object f627d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Object f628e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Object f629f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Object f630g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f631h;

    public u(Context context, int i6) {
        if (i6 == 2) {
            this.f624a = "";
            this.f626c = "";
            this.f627d = "";
            this.f628e = "";
            this.f629f = "";
            this.f630g = "";
            this.f631h = null;
            this.f625b = context;
            return;
        }
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(xn.s.c0(context, R.attr.materialCalendarStyle, MaterialCalendar.class.getCanonicalName()).data, d6.a.f8353s);
        this.f624a = v0.c.a(context, typedArrayObtainStyledAttributes.getResourceId(3, 0));
        this.f630g = v0.c.a(context, typedArrayObtainStyledAttributes.getResourceId(1, 0));
        this.f625b = v0.c.a(context, typedArrayObtainStyledAttributes.getResourceId(2, 0));
        this.f626c = v0.c.a(context, typedArrayObtainStyledAttributes.getResourceId(4, 0));
        ColorStateList colorStateListE = k9.a.E(context, typedArrayObtainStyledAttributes, 6);
        this.f627d = v0.c.a(context, typedArrayObtainStyledAttributes.getResourceId(8, 0));
        this.f628e = v0.c.a(context, typedArrayObtainStyledAttributes.getResourceId(7, 0));
        this.f629f = v0.c.a(context, typedArrayObtainStyledAttributes.getResourceId(9, 0));
        Paint paint = new Paint();
        this.f631h = paint;
        paint.setColor(colorStateListE.getDefaultColor());
        typedArrayObtainStyledAttributes.recycle();
    }

    public static JSONObject a() {
        JSONObject jSONObject = new JSONObject();
        try {
            StatFs statFs = new StatFs(Environment.getDataDirectory().getPath());
            jSONObject.put("TOTAL", (statFs.getBlockCountLong() * statFs.getBlockSizeLong()) >> 20);
            StatFs statFs2 = new StatFs(Environment.getDataDirectory().getPath());
            jSONObject.put("FREE", (statFs2.getAvailableBlocksLong() * statFs2.getBlockSizeLong()) >> 20);
        } catch (JSONException e3) {
            xn.s.o(e3.getMessage());
        }
        return jSONObject;
    }

    public static JSONObject b() {
        long nativeHeapFreeSize = Debug.getNativeHeapFreeSize() >> 20;
        long nativeHeapSize = Debug.getNativeHeapSize() >> 20;
        long nativeHeapAllocatedSize = Debug.getNativeHeapAllocatedSize() >> 20;
        xn.s.m("[NativeHeap] nativeHeapSize : " + nativeHeapSize + " nativeHeapFree : " + nativeHeapFreeSize + " nativeHeapAllocatedSize : " + nativeHeapAllocatedSize);
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("HEAP_SIZE", nativeHeapSize);
            jSONObject.put("HEAP_FREE", nativeHeapFreeSize);
            jSONObject.put("HEAD_ALLOC", nativeHeapAllocatedSize);
        } catch (JSONException e3) {
            xn.s.o(e3.getMessage());
        }
        return jSONObject;
    }

    public static JSONObject c() {
        Runtime runtime = Runtime.getRuntime();
        long j10 = runtime.totalMemory() >> 20;
        long jFreeMemory = runtime.freeMemory() >> 20;
        long jMaxMemory = runtime.maxMemory() >> 20;
        xn.s.m("[VM] TotalMemory : " + j10 + " FreeMemory : " + jFreeMemory + " maxMemory : " + jMaxMemory);
        JSONObject jSONObject = new JSONObject();
        try {
            jSONObject.put("TOTAL", j10);
            jSONObject.put("FREE", jFreeMemory);
            jSONObject.put("MAX", jMaxMemory);
        } catch (JSONException e3) {
            xn.s.o(e3.getMessage());
        }
        return jSONObject;
    }
}
