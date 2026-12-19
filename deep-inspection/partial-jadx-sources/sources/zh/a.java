package zh;

import android.app.Service;
import android.content.ContentResolver;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.IBinder;
import android.util.Log;
import android.widget.ImageView;
import com.android.systemui.shared.launcher.ViewCompat;
import com.android.systemui.shared.system.QuickStepContract;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.app.honeyspace.edge.cocktailsettings.EdgePanels;
import com.samsung.app.honeyspace.edge.settings.CheckForUpdateProvider;
import dagger.hilt.android.components.ServiceComponent;
import dagger.hilt.android.internal.builders.ServiceComponentBuilder;
import dagger.internal.Preconditions;
import fe.g;
import fm.l;
import fm.p;
import g9.v1;
import gl.r;
import gl.t;
import hk.o;
import ik.f;
import im.m;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.lang.ref.WeakReference;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.logging.Logger;
import org.json.JSONObject;
import sh.d;
import tk.c;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements o, ServiceComponentBuilder, p {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f26390e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Object f26391h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Object f26392i;

    public /* synthetic */ a(int i6, Object obj, Object obj2) {
        this.f26390e = i6;
        this.f26392i = obj;
        this.f26391h = obj2;
    }

    public static boolean b(a aVar) {
        ImageView imageView = (ImageView) ((WeakReference) aVar.f26391h).get();
        f fVar = (f) ((WeakReference) aVar.f26392i).get();
        if (imageView == null || imageView.getVisibility() != 0) {
            return false;
        }
        return fVar.equals(imageView.getTag());
    }

    @Override // fm.p
    public final void a(d dVar) {
        if (dVar.f22559b) {
            ((v1) ((g) this.f26392i).f11185h).a((l) ((JSONObject) this.f26391h));
        } else {
            ((v1) ((g) this.f26392i).f11185h).a(new l(10));
        }
    }

    @Override // dagger.hilt.android.internal.builders.ServiceComponentBuilder
    public final ServiceComponent build() {
        Preconditions.checkBuilderRequirement((Service) this.f26392i, Service.class);
        return new r((t) this.f26391h);
    }

    public final Object c(IBinder iBinder) {
        if (iBinder != null) {
            Object obj = this.f26392i;
            if (((Method) obj) != null) {
                try {
                    return ((Method) obj).invoke(null, iBinder);
                } catch (IllegalAccessException e3) {
                    Log.e("Edge.AbstractStubReflection", "IllegalAccessException encountered invoking asInterface " + e3);
                    System.err.println("Edge.AbstractStubReflection IllegalAccessException encountered invoking asInterface " + e3);
                    return null;
                } catch (InvocationTargetException e10) {
                    Log.e("Edge.AbstractStubReflection", "InvocationTargetException encountered invoking asInterface " + e10);
                    return null;
                }
            }
        }
        Log.i("Edge.AbstractStubReflection", "Cannot invoke asInterface");
        return null;
    }

    public final im.a d() {
        String str = ((Boolean) this.f26391h) == null ? " sampleToLocalSpanStore" : "";
        if (str.isEmpty()) {
            return new im.a(((Boolean) this.f26391h).booleanValue(), (m) this.f26392i);
        }
        throw new IllegalStateException("Missing required properties:".concat(str));
    }

    public final boolean e(File file, BufferedOutputStream bufferedOutputStream) {
        boolean z2;
        boolean z3 = true;
        try {
            BufferedInputStream bufferedInputStream = new BufferedInputStream(new FileInputStream(file));
            try {
                f(bufferedInputStream, bufferedOutputStream);
                try {
                    bufferedInputStream.close();
                } catch (Exception e3) {
                    e = e3;
                    z2 = true;
                    Log.e((String) this.f26391h, String.format("copyFileToStream %s Exception %s", file.getName(), Log.getStackTraceString(e)));
                    z3 = z2;
                }
            } catch (Throwable th2) {
                try {
                    bufferedInputStream.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } catch (Exception e10) {
            e = e10;
            z2 = false;
        }
        Log.v((String) this.f26391h, "copyFileToStream result :" + z3 + ", srcFile : " + file.getAbsolutePath() + "(" + file.length() + ")");
        return z3;
    }

    public final boolean f(BufferedInputStream bufferedInputStream, BufferedOutputStream bufferedOutputStream) throws IOException {
        byte[] bArr = new byte[AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM];
        long j10 = 0;
        while (true) {
            long j11 = j10;
            do {
                int i6 = bufferedInputStream.read(bArr);
                if (i6 == -1) {
                    return true;
                }
                bufferedOutputStream.write(bArr, 0, i6);
                j11 += (long) i6;
            } while (j11 - j10 < QuickStepContract.SYSUI_STATE_IME_SWITCHER_SHOWING);
            j10 = j11;
        }
    }

    /* JADX WARN: Code duplicated, block: B:50:0x00a1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:0x00ae A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:65:? A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    public final String g(Uri uri) throws Throwable {
        BufferedInputStream bufferedInputStream;
        BufferedInputStream bufferedInputStream2;
        Exception e3;
        InputStream inputStreamOpenInputStream;
        String strI;
        InputStream inputStream = null;
        try {
            inputStreamOpenInputStream = ((ContentResolver) this.f26392i).openInputStream(uri);
            try {
                bufferedInputStream2 = new BufferedInputStream(inputStreamOpenInputStream);
                try {
                    try {
                        strI = i(bufferedInputStream2);
                        if (inputStreamOpenInputStream != null) {
                            try {
                                inputStreamOpenInputStream.close();
                            } catch (IOException unused) {
                                Log.e((String) this.f26391h, "inputStream close exception");
                            }
                        }
                        try {
                            bufferedInputStream2.close();
                        } catch (IOException unused2) {
                            Log.e((String) this.f26391h, "bInputStream close exception");
                        }
                    } catch (Exception e10) {
                        e3 = e10;
                        Log.e((String) this.f26391h, String.format("getDataFromUri %s Exception %s", uri, Log.getStackTraceString(e3)));
                        if (inputStreamOpenInputStream != null) {
                            try {
                                inputStreamOpenInputStream.close();
                            } catch (IOException unused3) {
                                Log.e((String) this.f26391h, "inputStream close exception");
                            }
                        }
                        if (bufferedInputStream2 != null) {
                            try {
                                bufferedInputStream2.close();
                            } catch (IOException unused4) {
                                Log.e((String) this.f26391h, "bInputStream close exception");
                            }
                        }
                        strI = "";
                    }
                } catch (Throwable th2) {
                    th = th2;
                    inputStream = bufferedInputStream2;
                    InputStream inputStream2 = inputStreamOpenInputStream;
                    bufferedInputStream = inputStream;
                    inputStream = inputStream2;
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                        } catch (IOException unused5) {
                            Log.e((String) this.f26391h, "inputStream close exception");
                        }
                    }
                    if (bufferedInputStream == 0) {
                        throw th;
                    }
                    try {
                        bufferedInputStream.close();
                        throw th;
                    } catch (IOException unused6) {
                        Log.e((String) this.f26391h, "bInputStream close exception");
                        throw th;
                    }
                }
            } catch (Exception e11) {
                bufferedInputStream2 = null;
                e3 = e11;
            } catch (Throwable th3) {
                th = th3;
                InputStream inputStream3 = inputStreamOpenInputStream;
                bufferedInputStream = inputStream;
                inputStream = inputStream3;
                if (inputStream != null) {
                    inputStream.close();
                }
                if (bufferedInputStream == 0) {
                    throw th;
                }
                bufferedInputStream.close();
                throw th;
            }
        } catch (Exception e12) {
            bufferedInputStream2 = null;
            e3 = e12;
            inputStreamOpenInputStream = null;
        } catch (Throwable th4) {
            th = th4;
            bufferedInputStream = 0;
            if (inputStream != null) {
                inputStream.close();
            }
            if (bufferedInputStream == 0) {
                throw th;
            }
            bufferedInputStream.close();
            throw th;
        }
        Log.v((String) this.f26391h, "getDataFromUri result :" + strI + ", srcUri : " + uri + ")");
        return strI;
    }

    @Override // hk.o
    public final void getClickedBtn(boolean z2) {
        if (z2) {
            c cVar = ((EdgePanels) this.f26392i).w;
            cVar.getClass();
            Bundle bundle = new Bundle();
            bundle.putBoolean("confirmed", true);
            cVar.f23266a.getContentResolver().call(CheckForUpdateProvider.f8062e, "setNetworkConnConfirmed", (String) null, bundle);
            hi.a.s0((EdgePanels) this.f26392i, (Intent) this.f26391h);
        }
    }

    public final f h() {
        return (f) ((WeakReference) this.f26392i).get();
    }

    /* JADX WARN: Code duplicated, block: B:23:0x004f  */
    /* JADX WARN: Code duplicated, block: B:40:? A[RETURN, SYNTHETIC] */
    public final String i(BufferedInputStream bufferedInputStream) {
        StringBuilder sb2;
        BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(bufferedInputStream));
        try {
            try {
                char[] cArr = new char[ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION];
                sb2 = null;
                while (true) {
                    try {
                        int i6 = bufferedReader.read(cArr);
                        if (i6 <= 0) {
                            break;
                        }
                        if (sb2 == null) {
                            sb2 = new StringBuilder(ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION);
                        }
                        sb2.append(cArr, 0, i6);
                    } catch (IOException e3) {
                        e = e3;
                        Log.e((String) this.f26391h, String.format("getStreamData ex : %s", Log.getStackTraceString(e)));
                        try {
                            bufferedReader.close();
                        } catch (IOException unused) {
                            Log.e((String) this.f26391h, "getStreamData close ex");
                        }
                        if (sb2 == null) {
                            return null;
                        }
                        return sb2.toString();
                    }
                }
            } catch (IOException e10) {
                e = e10;
                sb2 = null;
            }
            bufferedReader.close();
            if (sb2 == null) {
                return null;
            }
            return sb2.toString();
        } catch (Throwable th2) {
            try {
                bufferedReader.close();
            } catch (IOException unused2) {
                Log.e((String) this.f26391h, "getStreamData close ex");
            }
            throw th2;
        }
    }

    @Override // hk.o
    public final void onDismiss() {
    }

    @Override // dagger.hilt.android.internal.builders.ServiceComponentBuilder
    public final ServiceComponentBuilder service(Service service) {
        this.f26392i = (Service) Preconditions.checkNotNull(service);
        return this;
    }

    public final String toString() {
        switch (this.f26390e) {
            case 8:
                return (String) this.f26391h;
            default:
                return super.toString();
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a(t tVar, int i6) {
        this(tVar);
        this.f26390e = 5;
    }

    public /* synthetic */ a(Object obj, Object obj2, int i6) {
        this.f26390e = i6;
        this.f26391h = obj;
        this.f26392i = obj2;
    }

    public a(int i6) {
        this.f26390e = i6;
        if (i6 != 9) {
            Log.i("Edge.AbstractStubReflection", "Load reflections");
            if (((Class) this.f26391h) == null) {
                try {
                    this.f26391h = Class.forName("android.view.IWindowManager$Stub");
                } catch (ClassNotFoundException e3) {
                    Log.e("Edge.AbstractStubReflection", "Unable to instantiate class " + e3);
                }
            }
            Object obj = this.f26391h;
            if (((Class) obj) == null) {
                Log.i("Edge.AbstractStubReflection", "There's no android.view.IWindowManager$Stub");
                return;
            }
            if (((Method) this.f26392i) == null) {
                try {
                    this.f26392i = ((Class) obj).getMethod("asInterface", IBinder.class);
                } catch (NoSuchMethodException e10) {
                    Log.e("Edge.AbstractStubReflection", "No method " + e10);
                }
            }
        }
    }

    public a(ContentResolver contentResolver) {
        this.f26390e = 0;
        this.f26392i = contentResolver;
        this.f26391h = k9.c.t0().concat(a.class.getSimpleName());
    }

    public a(ImageView imageView, f fVar) {
        this.f26390e = 3;
        imageView.setTag(fVar);
        this.f26391h = new WeakReference(imageView);
        this.f26392i = new WeakReference(fVar);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public a(Object obj) {
        this();
        this.f26390e = 8;
    }

    public a() {
        this.f26390e = 8;
        Logger logger = gm.c.f12562c;
        this.f26391h = "opencensus-trace-span-key";
        this.f26392i = null;
    }

    public a(t tVar) {
        this.f26390e = 5;
        this.f26391h = tVar;
    }
}
