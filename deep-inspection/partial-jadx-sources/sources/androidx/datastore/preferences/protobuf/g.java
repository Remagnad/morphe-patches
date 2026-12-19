package androidx.datastore.preferences.protobuf;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.util.Log;
import android.view.View;
import androidx.appcompat.widget.b3;
import com.honeyspace.sdk.source.action.FolderPreClickListener;
import java.io.FileNotFoundException;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class g implements FolderPreClickListener, x9.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f1784e;

    public /* synthetic */ g(int i6) {
        this.f1784e = i6;
    }

    public static int a(Context context, Uri uri) throws FileNotFoundException {
        Resources resourcesForApplication;
        mm.n nVar;
        String authority = uri.getAuthority();
        if (authority != null) {
            try {
                resourcesForApplication = context.getPackageManager().getResourcesForApplication(authority);
                nVar = mm.n.f17980a;
            } catch (PackageManager.NameNotFoundException unused) {
                throw new FileNotFoundException(b3.e("No package found for authority: ", uri));
            }
        } else {
            resourcesForApplication = null;
            nVar = null;
        }
        if (nVar == null) {
            throw new FileNotFoundException(b3.e("No authority: ", uri));
        }
        List<String> pathSegments = uri.getPathSegments();
        if (pathSegments == null) {
            throw new FileNotFoundException(b3.e("No path: ", uri));
        }
        int size = pathSegments.size();
        int identifier = 0;
        if (size == 1) {
            try {
                String str = pathSegments.get(0);
                gi.k.l(str, "path[0]");
                identifier = Integer.parseInt(str);
            } catch (NumberFormatException unused2) {
                throw new FileNotFoundException(b3.e("Single path segment is not a resource ID: ", uri));
            }
        } else {
            if (size != 2) {
                throw new FileNotFoundException(b3.e("More than two path segments: ", uri));
            }
            if (resourcesForApplication != null) {
                identifier = resourcesForApplication.getIdentifier(pathSegments.get(1), pathSegments.get(0), authority);
            }
        }
        if (identifier != 0) {
            return identifier;
        }
        throw new FileNotFoundException(b3.e("No resource found for: ", uri));
    }

    @Override // com.honeyspace.sdk.source.action.FolderPreClickListener
    public boolean onClick(View view, int i6) {
        switch (this.f1784e) {
            case 0:
                gi.k.m(view, "view");
                break;
            case 1:
                gi.k.m(view, "view");
                break;
            default:
                gi.k.m(view, "view");
                break;
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00dd  */
    @Override // x9.c
    public BitmapDrawable transformer(Context context, Uri uri) {
        Bitmap bitmapCreateBitmap;
        Bitmap bitmapCreateBitmap2;
        switch (this.f1784e) {
            case 0:
                gi.k.m(context, "context");
                gi.k.m(uri, "uri");
                try {
                    int iA = a(context, uri);
                    Context contextCreateConfigurationContext = context.createPackageContext(uri.getAuthority(), 0).createConfigurationContext(context.getResources().getConfiguration());
                    Resources resources = context.getResources();
                    Drawable drawable = contextCreateConfigurationContext.getDrawable(iA);
                    int i6 = context.getResources().getConfiguration().densityDpi;
                    if (drawable != null) {
                        try {
                            bitmapCreateBitmap2 = Bitmap.createBitmap(drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
                            bitmapCreateBitmap2.setDensity(i6);
                            Canvas canvas = new Canvas(bitmapCreateBitmap2);
                            drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
                            drawable.draw(canvas);
                        } catch (Exception e3) {
                            Log.i("getBitmapFromDrawable", e3.toString());
                            bitmapCreateBitmap2 = null;
                        }
                        break;
                    } else {
                        bitmapCreateBitmap2 = null;
                    }
                    return new BitmapDrawable(resources, bitmapCreateBitmap2);
                } catch (Exception e10) {
                    Log.i("AndroidResourcesTransformer", "transformer Exception : " + e10);
                    return null;
                }
            default:
                gi.k.m(context, "context");
                gi.k.m(uri, "uri");
                String path = uri.getPath();
                if (path == null) {
                    return null;
                }
                PackageInfo packageArchiveInfo = context.getPackageManager().getPackageArchiveInfo(path, 1);
                if (packageArchiveInfo != null) {
                    try {
                        ApplicationInfo applicationInfo = packageArchiveInfo.applicationInfo;
                        gi.k.l(applicationInfo, "it.applicationInfo");
                        applicationInfo.sourceDir = path;
                        applicationInfo.publicSourceDir = path;
                        Drawable drawableLoadIcon = applicationInfo.icon != 0 ? applicationInfo.loadIcon(context.getPackageManager()) : null;
                        if (drawableLoadIcon != null) {
                            bitmapCreateBitmap = Bitmap.createBitmap(128, 128, Bitmap.Config.ARGB_8888);
                            Canvas canvas2 = new Canvas(bitmapCreateBitmap);
                            drawableLoadIcon.setBounds(0, 0, 127, 127);
                            drawableLoadIcon.draw(canvas2);
                        } else {
                            bitmapCreateBitmap = null;
                        }
                    } catch (Exception e11) {
                        e11.printStackTrace();
                    } catch (OutOfMemoryError e12) {
                        e12.printStackTrace();
                    }
                    break;
                } else {
                    bitmapCreateBitmap = null;
                }
                if (bitmapCreateBitmap != null) {
                    return new BitmapDrawable(context.getResources(), bitmapCreateBitmap);
                }
                return null;
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g(int i6, int i10) {
        this(0);
        this.f1784e = i6;
        int i11 = 1;
        if (i6 != 1) {
        } else {
            this(i11);
        }
    }
}
